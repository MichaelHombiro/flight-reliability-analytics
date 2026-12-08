"""Retrieve official Reporting Carrier records; retain EVERY flight touching SFO or JFK."""
from pathlib import Path
import urllib.request, zipfile, hashlib, json, time, concurrent.futures, gzip
import pandas as pd
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parent
OUT = ROOT / '02_Flight_Reliability_and_Disruption' / 'data' / 'raw'
CACHE = ROOT.parent / 'download_cache'
AIRPORTS = {'SFO', 'JFK'}
OUT.mkdir(parents=True, exist_ok=True)
CACHE.mkdir(parents=True, exist_ok=True)

def get_month(month):
    url = f'https://transtats.bts.gov/PREZIP/On_Time_Reporting_Carrier_On_Time_Performance_1987_present_2025_{month}.zip'
    zpath = CACHE / f'otp_2025_{month:02}.zip'
    target = OUT / f'otp_2025_{month:02}_SFO_JFK.csv.gz'
    meta = target.with_suffix('.manifest.json')
    if meta.exists() and target.exists():
        previous=json.loads(meta.read_text())
        with target.open('rb') as f:
            if hashlib.file_digest(f,'sha256').hexdigest()==previous['extract_sha256']:
                return previous
        raise RuntimeError('Existing extract hash differs from manifest; preserve it and investigate before retrieving again.')
    start = time.monotonic()
    if not zpath.exists():
        for attempt in range(3):
            try:
                request = urllib.request.Request(url, headers={'User-Agent':'AirlinePortfolio/1.0 public-data reproducibility'})
                with urllib.request.urlopen(request, timeout=90) as response, zpath.with_suffix('.partial').open('wb') as f:
                    while block := response.read(1024 * 1024):
                        f.write(block)
                zpath.with_suffix('.partial').replace(zpath)
                break
            except Exception:
                if attempt == 2: raise
    total = kept = 0
    with zipfile.ZipFile(zpath) as archive:
        member = next(n for n in archive.namelist() if n.lower().endswith('.csv'))
        with archive.open(member) as f, gzip.open(target, 'wt', encoding='utf-8', newline='') as out:
            for chunk in pd.read_csv(f, dtype=str, keep_default_na=False, chunksize=75000):
                total += len(chunk)
                selected = chunk.loc[chunk['Origin'].isin(AIRPORTS) | chunk['Dest'].isin(AIRPORTS)]
                selected.to_csv(out, index=False, header=kept==0)
                kept += len(selected)
    result = {'month':month, 'url':url, 'retrieved':datetime.now(timezone.utc).date().isoformat(), 'zip_member':member,
              'source_rows':total, 'retained_rows':kept, 'excluded_rows':total-kept,
              'filter':"Origin IN ('SFO','JFK') OR Dest IN ('SFO','JFK')", 'sampling':'None',
              'source_zip_bytes':zpath.stat().st_size,
              'source_zip_sha256':hashlib.file_digest(zpath.open('rb'),'sha256').hexdigest(),
              'extract_bytes':target.stat().st_size,
              'extract_sha256':hashlib.file_digest(target.open('rb'),'sha256').hexdigest(),
              'elapsed_seconds':round(time.monotonic()-start,2)}
    meta.write_text(json.dumps(result, indent=2))
    print(json.dumps(result), flush=True)
    return result

if __name__ == '__main__':
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        results = list(pool.map(get_month, range(1,13)))
    (OUT / 'retrieval_manifest.json').write_text(json.dumps(results, indent=2))
    print('COMPLETE', sum(x['retained_rows'] for x in results), flush=True)
