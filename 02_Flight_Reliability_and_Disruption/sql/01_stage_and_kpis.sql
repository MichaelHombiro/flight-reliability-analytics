-- GoogleSQL. Replace YOUR_PROJECT and YOUR_BUCKET. Cloud execution/dry run NOT performed.
-- Fixed snapshot; run only in your own empty portfolio datasets. CREATE OR REPLACE updates these portfolio objects.
CREATE OR REPLACE TABLE `YOUR_PROJECT.p2_stage.flights`
PARTITION BY FlightDate CLUSTER BY OriginAirportID, DestAirportID, CarrierID AS
WITH typed AS (
 SELECT SAFE_CAST(FlightDate AS DATE) FlightDate,
 SAFE_CAST(DOT_ID_Reporting_Airline AS INT64) CarrierID,
 Reporting_Airline Carrier, Flight_Number_Reporting_Airline FlightNumber,
 SAFE_CAST(OriginAirportID AS INT64) OriginAirportID,Origin,
 SAFE_CAST(DestAirportID AS INT64) DestAirportID,Dest,
 SAFE_CAST(CRSDepTime AS INT64) CRSDepTime,
 SAFE_CAST(ArrDelay AS FLOAT64) ArrivalDelay,
 SAFE_CAST(ArrDelayMinutes AS FLOAT64) NonnegativeArrivalDelay,
 SAFE_CAST(Cancelled AS FLOAT64)=1 Cancelled,
 SAFE_CAST(Diverted AS FLOAT64)=1 Diverted,
 SAFE_CAST(CarrierDelay AS FLOAT64) CarrierDelay,
 SAFE_CAST(WeatherDelay AS FLOAT64) WeatherDelay,
 SAFE_CAST(NASDelay AS FLOAT64) NASDelay,
 SAFE_CAST(SecurityDelay AS FLOAT64) SecurityDelay,
 SAFE_CAST(LateAircraftDelay AS FLOAT64) LateAircraftDelay,
 SourceFile, SAFE_CAST(SourceRow AS INT64) SourceRow
 FROM `YOUR_PROJECT.p2_raw.source`
)
SELECT *,
 CONCAT(CAST(FlightDate AS STRING),'|',CAST(CarrierID AS STRING),'|',FlightNumber,'|',CAST(OriginAirportID AS STRING),'|',CAST(DestAirportID AS STRING),'|',CAST(CRSDepTime AS STRING)) FlightKey,
 NOT Cancelled AND NOT Diverted AND ArrivalDelay IS NOT NULL EligibleArrival,
 CASE WHEN CRSDepTime=2400 THEN 0 WHEN DIV(CRSDepTime,100) BETWEEN 0 AND 23 AND MOD(CRSDepTime,100) BETWEEN 0 AND 59 THEN 60*DIV(CRSDepTime,100)+MOD(CRSDepTime,100) END ScheduledDepartureMinute,
 IF(CRSDepTime=2400,1,0) ScheduledDepartureDayOffset
FROM typed;

CREATE OR REPLACE VIEW `YOUR_PROJECT.p2_curated.monthly_reliability` AS
SELECT DATE_TRUNC(FlightDate,MONTH) MonthDate, OriginAirportID, CarrierID,
 COUNT(*) ScheduledFlights, COUNTIF(EligibleArrival) EligibleArrivals,
 COUNTIF(EligibleArrival AND ArrivalDelay<15) OnTimeArrivals,
 COUNTIF(Cancelled) CancelledFlights,COUNTIF(Diverted) DivertedFlights,
 SAFE_DIVIDE(COUNTIF(EligibleArrival AND ArrivalDelay<15),COUNTIF(EligibleArrival)) OnTimeRate,
 SAFE_DIVIDE(COUNTIF(Cancelled),COUNT(*)) CancellationRate,
 SAFE_DIVIDE(COUNTIF(Diverted),COUNT(*)) DiversionRate,
 AVG(IF(EligibleArrival,ArrivalDelay,NULL)) MeanSignedArrivalDelay
FROM `YOUR_PROJECT.p2_stage.flights` GROUP BY 1,2,3;
