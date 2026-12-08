let
    Root = if Text.Trim(DataRoot) = "" then error "Set the DataRoot parameter to the extracted portfolio folder before refreshing." else Text.TrimEnd(DataRoot, {"/", "\"}),
    Source = Csv.Document(File.Contents(Root & "/02_Flight_Reliability_and_Disruption/data/model/FactFlight.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Nulls = Table.ReplaceValue(Headers, "", null, Replacer.ReplaceValue, Table.ColumnNames(Headers)),
    Typed = Table.TransformColumnTypes(Nulls, {{"FlightKey", type text}, {"FlightDate", type date}, {"CarrierID", Int64.Type}, {"FlightNumber", type text}, {"OriginAirportID", Int64.Type}, {"DestAirportID", Int64.Type}, {"RouteKey", type text}, {"CRSDepTime", type text}, {"ScheduledDepartureMinute", Int64.Type}, {"ScheduledDepartureDayOffset", Int64.Type}, {"DepartureBand", type text}, {"ArrivalDelay", type number}, {"NonnegativeArrivalDelay", type number}, {"DepartureDelay", type number}, {"Cancelled", Int64.Type}, {"Diverted", Int64.Type}, {"EligibleArrival", Int64.Type}, {"OnTimeArrival", Int64.Type}, {"ArrivalBand", type text}, {"ArrivalBandSort", Int64.Type}, {"CancellationCode", type text}, {"DistanceMiles", type number}, {"CarrierDelay", type number}, {"WeatherDelay", type number}, {"NASDelay", type number}, {"SecurityDelay", type number}, {"LateAircraftDelay", type number}, {"SourceFile", type text}, {"SourceRow", Int64.Type}}, "en-US")
in
    Typed
