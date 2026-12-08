let
    Root = if Text.Trim(DataRoot) = "" then error "Set the DataRoot parameter to the extracted portfolio folder before refreshing." else Text.TrimEnd(DataRoot, {"/", "\"}),
    Source = Csv.Document(File.Contents(Root & "/02_Flight_Reliability_and_Disruption/data/model/FactDelayCause.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Nulls = Table.ReplaceValue(Headers, "", null, Replacer.ReplaceValue, Table.ColumnNames(Headers)),
    Typed = Table.TransformColumnTypes(Nulls, {{"FlightKey", type text}, {"DelayCause", type text}, {"Minutes", type number}}, "en-US")
in
    Typed
