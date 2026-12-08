# Initial PBIP source and data release

Independent aviation analytics case study, based on official public records.

Included: editable Power BI PBIP/PBIR/TMDL definitions, DAX and Power Query, SQL, management brief, data contract, source manifests, and local validation evidence. The attached data archive includes source records and prepared CSV/Parquet files.

## Open the project

1. Download and extract the repository source.
2. Run `python prepare_data.py` from its root, or supply the downloaded data archive with `--archive`.
3. Run `python configure_DataRoot.py` with Desktop closed; open the supplied PBIP and follow `shared/Windows_Desktop_Guide.md`.

Data archive: `flight-reliability-analytics-data.zip`  
SHA-256: `6d17efd8b9da33c09989d1f66e3a4fb91089ca4a932afe220bb1951748c6e80b`

## Validation and status

The standalone rebuild reproduced all model CSV files byte-for-byte. The original three-project portfolio passed 104 local data/static checks. Power BI Desktop refresh, report rendering, DAX runtime verification and native PBIX export remain pending. BigQuery execution remains pending. This release is marked **pre-release** until Desktop acceptance is completed.

The project is independent and AI-assisted. It makes no claim of airline endorsement, employment or achieved business uplift.
