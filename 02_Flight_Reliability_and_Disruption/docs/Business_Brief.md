# Flight reliability and disruption

Intended consumer: Operations performance analyst, disruption planning lead and airline CX analyst. Decision supported: Locate reliability patterns worth investigation using correct flight-level denominators.

Independent portfolio case study. Target native filename: `02_Flight_Reliability_and_Disruption.pbix`; delivered editable entry point: `02_Flight_Reliability_and_Disruption.pbip`. PBIX creation and Desktop execution are pending.

## Business-to-technical requirements

| Requirement | Technical output | Acceptance |
| --- | --- | --- |
| Trust headline numbers and their populations | Explicit fact grain, typed CSV/M, KPI definitions | At least three source-table reconciliations; exact counts and ratio tolerance 0.000001 |
| Compare relevant groups without duplicate records | Star model, one-to-many filters and unique keys | Keys/cardinality pass; selected group and grand totals match source |
| See uncertainty and coverage | Visible methodology page, sample/volume flags and source notes | Reviewer can identify period, denominator, exclusions and limits |
| Answer management questions | Four focused report pages plus brief | Desktop renders, navigation/filters work and claims remain within observed data |
| Reuse the analytical product | Data contract, model Parquet, GoogleSQL and lineage manifest | Names/types stable; source revision and refresh documented |
| Rebuild on another laptop | Root parameter, raw extracts, scripts and dependency versions | Actual relocated Desktop refresh succeeds, followed by saved/reopened PBIX |

The local data and static metadata checks passed. Desktop acceptance, BigQuery deployment and any Alteryx execution remain pending. Business outcomes are not acceptance evidence because no intervention was delivered. Product owner/steward roles in the contract are proposed portfolio responsibilities, not an assigned Qatar Airways organization structure.
