@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS mit Eingabeparametern'
@Metadata.ignorePropagatedAnnotations: false
define view entity Z00_PARAMETERS
  with parameters
  
    DemoCurrency : /dmo/currency_code,
    @EndUserText.label: 'X für freie Plätze,   für belegt Plätze '  
    FreeOccupied : abap.char( 1 ),
    @Environment.systemField: #SYSTEM_LANGUAGE
    Language     : spras,
    @EndUserText.label: 'Nur Flüge nach Datum berücksichtigen ' 
    @Environment.systemField: #SYSTEM_DATE
    FirstFlightDate : /dmo/flight_date

   as select from /DMO/I_Flight
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,    
 
    MaximumSeats,
    OccupiedSeats,
    
// 1

   $parameters.DemoCurrency as Targetcurrency,
   
   $parameters.FreeOccupied as FreeOccupied_1,
   
   $parameters.Language     as Language_1,
   
   $parameters.FirstFlightDate as FirstFlightDate_1,
   
// 2

   case 
     when upper( $parameters.FreeOccupied ) = 'X'
//     or $parameters.FreeOccupied = 'x'
      then MaximumSeats - OccupiedSeats
      end as FreeSeats, 

// 3
    
     @Semantics.amount.currencyCode: 'TargetCurrency'
      currency_conversion( amount => Price, 
                           source_currency => CurrencyCode, 
                           target_currency => $parameters.DemoCurrency, 
                           exchange_rate_date => $session.user_date, error_handling => 'SET_TO_NULL' ) as PriceConverted, 
                           
// 4
   
   _Currency._Text[ 1: Language = $parameters.Language ].CurrencyName as CurrencyNam

}

// 5

  where /DMO/I_Flight.FlightDate > $parameters.FirstFlightDate
