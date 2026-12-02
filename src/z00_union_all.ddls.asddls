@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Union Union all'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_UNION_ALL as select from /DMO/I_Carrier
{
    @EndUserText.label: 'Kategorie'
    key 'Airline' as type,
    key AirlineID as id,
        Name
}
where CurrencyCode = 'GBP'

union all

select from /DMO/I_Airport

{

    key 'Airport' as type,
    key AirportID as id,
        Name
   
}
where City = 'London'
