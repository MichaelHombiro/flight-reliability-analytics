-- GoogleSQL. Replace YOUR_PROJECT and YOUR_BUCKET. Cloud execution/dry run NOT performed.
-- Fixed snapshot; run only in your own empty portfolio datasets. CREATE OR REPLACE updates these portfolio objects.
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `AirportID`) AND COUNTIF(`AirportID` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.DimOrigin`) AS 'DimOrigin key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `AirportID`) AND COUNTIF(`AirportID` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.DimDestination`) AS 'DimDestination key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `CarrierID`) AND COUNTIF(`CarrierID` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.DimCarrier`) AS 'DimCarrier key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `RouteKey`) AND COUNTIF(`RouteKey` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.DimRoute`) AS 'DimRoute key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `Date`) AND COUNTIF(`Date` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.DimDate`) AS 'DimDate key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `FlightKey`) AND COUNTIF(`FlightKey` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.FactFlight`) AS 'FactFlight key must be unique and nonnull';
ASSERT (SELECT COUNT(*) = COUNT(DISTINCT `Topic`) AND COUNTIF(`Topic` IS NULL)=0 FROM `YOUR_PROJECT.p2_curated.ReportNotes`) AS 'ReportNotes key must be unique and nonnull';
