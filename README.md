# Flight reliability and disruption

**Independent aviation analytics portfolio · Power BI / SQL / Python**

All flights touching SFO or JFK, January–December 2025. Official public records support a specific management question, with visible definitions, denominators and limitations.

## Measured findings

- 485,063 scheduled flights retained from 7,001,619 full-source records.
- On-time arrival: 368,801 / 477,463 eligible arrivals = 77.24%.
- Cancellations: 6,400 / 485,063 scheduled flights = 1.319%. July on-time arrival was 70.52%.

## Explore the work

- [Management brief](02_Flight_Reliability_and_Disruption/docs/Management_Brief.md) and [one-page PDF](02_Flight_Reliability_and_Disruption/docs/02_Management_Brief.pdf)
- [Business requirements](02_Flight_Reliability_and_Disruption/docs/Business_Brief.md), [data contract](02_Flight_Reliability_and_Disruption/docs/Data_Contract.json) and [model diagram](02_Flight_Reliability_and_Disruption/docs/Model_Diagram.md)
- [DAX measures](02_Flight_Reliability_and_Disruption/queries/Measures.dax), [Power Query](02_Flight_Reliability_and_Disruption/queries) and [GoogleSQL](02_Flight_Reliability_and_Disruption/sql)
- [Page layouts and bindings](02_Flight_Reliability_and_Disruption/docs/Visual_Bindings.csv), [source manifest](Sources.csv) and [validation](02_Flight_Reliability_and_Disruption/docs/Validation_Report.md)
- [Proposed GCP architecture](shared/GCP_Architecture_and_Runbook.md)

## Download and open

The source repository contains editable report/model definitions. Actual raw and prepared data are distributed as a [data release](https://github.com/MichaelHombiro/flight-reliability-analytics/releases/tag/v1.0.0-pbip) to keep large duplicate CSV/Parquet files out of Git history.

1. Download this repository using **Code > Download ZIP**, then extract it to a short path such as `C:\AP`.
2. Run `python prepare_data.py` (Python 3.11+), or download `flight-reliability-analytics-data.zip` from the release and run `python prepare_data.py --archive PATH_TO_ZIP`. This verifies the archive hash and puts data at the required paths.
3. Open `02_Flight_Reliability_and_Disruption/02_Flight_Reliability_and_Disruption.pbip` in current standard Windows Power BI Desktop. Set **DataRoot** to this repository's root, above the numbered folder. Alternatively, close Desktop and run `python configure_DataRoot.py` first.
4. Refresh, run `queries/Desktop_Reconciliation.dax` and complete the supplied Desktop acceptance checklist. Save as a genuine `.pbix`, close and reopen it only after these checks pass.

To rebuild from the packaged raw records: install `requirements.txt`, then run `python rebuild.py`. This standalone wrapper rebuilds only this project and resets DataRoot. It replaces generated files, so preserve manual edits first. The original preparation functions and PBIR/TMDL generation logic are retained. GoogleSQL is supplied separately and is not cloud-executed by this command.

The shared Windows and architecture guides originated in the three-project portfolio. References to other numbered projects are context; this repository contains project 2 only. Its root wrapper replaces the original all-project rebuild command. [Original snapshot summary](shared/data_summary.json) provides expected metrics.

## Validation and limits

Original source processing and independent local reconciliations passed; this project's evidence is in `shared` and `validation`. The three-project source package passed 104 data/static checks and regenerated 18 CSV tables unchanged. These are local-data and structural checks, **not Power BI Desktop runtime tests**.

- PBIP/PBIR/TMDL source is provided; **native PBIX creation and Desktop refresh, rendering and DAX validation are pending**.
- BigQuery scripts were authored and locally parsed; cloud dry runs and execution are pending.
- The Alteryx example belongs to the separate airport-experience project.
- The project was built with AI assistance. It is an independent case study, with no claim of airline employment, production deployment, endorsement or achieved business uplift.

The standalone repository rebuild also reproduced every model CSV byte-for-byte; see [standalone rebuild evidence](shared/Standalone_Rebuild_Validation.json).

For detailed scope and rights, see [source rights and retrieval](shared/Source_Rights_and_Retrieval.md). Source dates are observation dates, separate from portal updates. Any capacity scenario is explicitly hypothetical.
