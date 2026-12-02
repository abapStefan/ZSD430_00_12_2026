@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Literale im Vergleich'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_LITERALE_CDS
  as select from /dmo/flight
{
  'Hello' as Charakter,  //    Typ char
  '4711'  as Character2, //    TYP numc
  1       as integer1,   //    Typ int1
  -1      as integer2,   //    Typ int1
  256     as integer3,   //    Typ int2
  32768   as integer4,   //    Typ int4
  1.5     as float1      //    Typ fltp
}
