```mermaid
flowchart TD
    DimDate["DimDate · one"] -->|"Date to FlightDate"| FactFlight["FactFlight · many"]
    DimCarrier["DimCarrier · one"] -->|"CarrierID to CarrierID"| FactFlight["FactFlight · many"]
    DimOrigin["DimOrigin · one"] -->|"AirportID to OriginAirportID"| FactFlight["FactFlight · many"]
    DimDestination["DimDestination · one"] -->|"AirportID to DestAirportID"| FactFlight["FactFlight · many"]
    DimRoute["DimRoute · one"] -->|"RouteKey to RouteKey"| FactFlight["FactFlight · many"]
    FactFlight["FactFlight · one"] -->|"FlightKey to FlightKey"| FactDelayCause["FactDelayCause · many"]
```

All relationships are active, many-to-one and single direction from dimension to fact. The flight-cause extension receives filters through FactFlight. Disconnected ReportNotes and CapacityScenario have no relationships.
