@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abteilung Consumtion'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_DEPARTMENT as select from Z00_R_DEPARTMENT
{
    key Id,
    Description,
    HeadId,
    AssistantId,
//    CreatedBy,
//    CreatedAt,
//    LocalLastChangedBy,
//    LocalLastChangedAt,
//    LastChangedAt,
//    /* Associations */
     _Assistent,
     _Head,
     _Employee,
      
    max(_Employee.BirthDate) as youngster 

}
group by
    Id,
    Description,
    HeadId,
    AssistantId











