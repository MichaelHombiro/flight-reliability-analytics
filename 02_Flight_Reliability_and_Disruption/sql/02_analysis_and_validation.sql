-- GoogleSQL. Replace YOUR_PROJECT and YOUR_BUCKET. Cloud execution/dry run NOT performed.
-- Fixed snapshot; run only in your own empty portfolio datasets. CREATE OR REPLACE updates these portfolio objects.
SELECT m.*, o.Airport,
 LAG(OnTimeRate) OVER(PARTITION BY OriginAirportID,CarrierID ORDER BY MonthDate) PreviousMonthOnTimeRate,
 SUM(ScheduledFlights) OVER(PARTITION BY OriginAirportID,CarrierID ORDER BY MonthDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) ThreeObservedMonthsFlights
FROM `YOUR_PROJECT.p2_curated.monthly_reliability` m
JOIN `YOUR_PROJECT.p2_curated.DimOrigin` o ON m.OriginAirportID=o.AirportID;

ASSERT (SELECT COUNT(*)=COUNT(DISTINCT FlightKey) FROM `YOUR_PROJECT.p2_stage.flights`) AS 'Flight key unique';
ASSERT (SELECT COUNT(DISTINCT EXTRACT(MONTH FROM FlightDate))=12 FROM `YOUR_PROJECT.p2_stage.flights`) AS 'Twelve months';
SELECT COUNT(*) Scheduled,COUNTIF(EligibleArrival) Eligible,COUNTIF(Cancelled) Cancelled,
 COUNTIF(NOT Cancelled AND NOT Diverted AND ArrivalDelay IS NULL) UnexpectedMissing,
 SAFE_DIVIDE(COUNTIF(EligibleArrival AND ArrivalDelay<15),COUNTIF(EligibleArrival)) OnTimeRate
FROM `YOUR_PROJECT.p2_stage.flights`;
-- Cause minutes must be restricted to EligibleArrival AND ArrivalDelay>=15.
