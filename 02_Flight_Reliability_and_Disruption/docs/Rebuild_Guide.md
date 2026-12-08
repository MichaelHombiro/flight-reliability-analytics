# Rebuild Flight reliability and disruption

First follow `shared/Windows_Desktop_Guide.md`. The root DataRoot parameter must point above this numbered folder. Open `02_Flight_Reliability_and_Disruption.pbip`, refresh and use the supplied DAX reconciliation query; then save and reopen the genuine PBIX. This has not been executed in Desktop here.

## Data and model sequence

1. Inspect raw source files and Sources.csv; the dictionary folder records selected official definitions and source links.
2. Run this project's scripts/reproduce.py if you want to regenerate the prepared tables. The delivered CSV and Parquet are already prepared and locally reconciled.
3. Load every table in data/model through the corresponding queries/TABLE.m. Do not load both CSV and Parquet copies as duplicate facts. CSV is the default local Power Query source; Parquet supports Python/BigQuery.
4. Create the contract's relationships and model diagram, with single-direction dimension-to-fact filtering. Use declared keys and data types. Keep descriptive notes and scenario tables disconnected.
5. Add measures from Measures.dax with descriptions/formats from KPI_Dictionary.csv; do not summarize rate columns implicitly. Use Desktop_Reconciliation.dax for expected baseline checks.
6. Apply Report.Report/StaticResources/RegisteredResources/PortfolioTheme.json. Rebuild page layouts only if necessary using Visual_Bindings.csv (exact table/field/measure roles and positions) and the PBIR definitions (filters, actions, styling and tooltips).
7. Complete validation/Desktop_Acceptance_Checklist.csv, including a genuinely relocated refresh, before representing the report as working.

## Page catalogue

| Page | Visibility | Visual containers |
| --- | --- | --- |
| Executive reliability | Visible | 19 |
| Delay patterns | Visible | 19 |
| Airport and routes | Visible | 18 |
| Method and quality | Visible | 11 |
| Source records | Hidden drill-through | 10 |

Visual container counts include titles, source notes and navigation, not just charts. All visuals use native Power BI types; there are no paid custom visuals. Tooltips, clear buttons and drill-through are authored but require Desktop interaction testing.

## Tables and grain

| Table | Rows | Grain |
| --- | --- | --- |
| DimOrigin | 109 | One airport ID; independent role-playing dimension |
| DimDestination | 109 | One airport ID; independent role-playing dimension |
| DimCarrier | 11 | One DOT reporting carrier |
| DimRoute | 307 | One directional airport pair |
| DimDate | 365 | One calendar day |
| FactFlight | 485063 | One reporting-carrier scheduled flight |
| FactDelayCause | 543310 | One reported delay component per eligible delayed flight |
| ReportNotes | 9 | One report methodology or catalogue note |

The method page surfaces provenance and limitations. Model_Diagram.md records filter directions. Data_Contract.json includes column types/null counts, keys, version, proposed owners, quality rules and refresh expectations. The shared architecture explains source replacement with BigQuery and explicitly distinguishes executed local processing from unexecuted cloud work.
