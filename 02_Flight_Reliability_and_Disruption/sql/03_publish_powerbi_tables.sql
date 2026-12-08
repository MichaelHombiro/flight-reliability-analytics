-- GoogleSQL. Replace YOUR_PROJECT and YOUR_BUCKET. Cloud execution/dry run NOT performed.
-- Fixed snapshot; run only in your own empty portfolio datasets. CREATE OR REPLACE updates these portfolio objects.


-- This path publishes the prepared Python model outputs; it does not claim SQL recreated every dimension.

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_DimOrigin`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/DimOrigin.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.DimOrigin`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_DimOrigin`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_DimDestination`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/DimDestination.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.DimDestination`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_DimDestination`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_DimCarrier`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/DimCarrier.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.DimCarrier`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_DimCarrier`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_DimRoute`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/DimRoute.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.DimRoute`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_DimRoute`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_DimDate`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/DimDate.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.DimDate`
AS SELECT * REPLACE(DATE(Date) AS Date) FROM `YOUR_PROJECT.p2_raw.model_DimDate`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_FactFlight`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/FactFlight.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.FactFlight`
PARTITION BY FlightDate
CLUSTER BY CarrierID, OriginAirportID, DestAirportID
AS SELECT * REPLACE(DATE(FlightDate) AS FlightDate) FROM `YOUR_PROJECT.p2_raw.model_FactFlight`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_FactDelayCause`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/FactDelayCause.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.FactDelayCause`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_FactDelayCause`;

CREATE OR REPLACE EXTERNAL TABLE `YOUR_PROJECT.p2_raw.model_ReportNotes`
OPTIONS(format="PARQUET", uris=["gs://YOUR_BUCKET/p2/model/ReportNotes.parquet"]);

CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_curated.ReportNotes`
AS SELECT * FROM `YOUR_PROJECT.p2_raw.model_ReportNotes`;
