@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Parameter Benuzten'
@Metadata.ignorePropagatedAnnotations: false
define view entity Z00_PARAMETERS_USE 
 
  with parameters
     @Environment.systemField: #SYSTEM_LANGUAGE
     Language : spras,
     @Environment.systemField: #SYSTEM_DATE
     BeginWithFlightdate : /dmo/flight_date

as select from Z00_PARAMETERS(
     
     FreeOccupied : 'X',
     
     DemoCurrency : 'EUR',
     
     Language : $parameters.Language,
     
     FirstFlightDate: $parameters.BeginWithFlightdate )
     
     
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    MaximumSeats,
    OccupiedSeats,
    Targetcurrency,
    FreeOccupied_1,
    Language_1,
    FirstFlightDate_1,
    FreeSeats,
    PriceConverted,
    CurrencyNam
}
