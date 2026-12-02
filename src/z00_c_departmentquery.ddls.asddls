@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abteilung (Abfrage)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_DEPARTMENTQUERY
with parameters
   
   p_target_cur : /dmo/currency_code,
   @EndUserText.label: 'Date of evalution'
   @Environment.systemField: #SYSTEM_DATE
   p_date : abap.dats

 as select from Z00_C_EMPLOYEEQUERYP( 
                         p_target_curr: $parameters.p_target_cur,
                         p_date:  $parameters.p_date ) as e
                         
 right outer join Z00_R_DEPARTMENT as d
 on e.DepartmentId = d.Id
{
    d.Id,
    d.Description,
    avg( e.CompanyAffilation as abap.dec( 11,1 ) ) as AverageAffilation,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    sum( e.MonthlySalaryConverted )  as TotalMonthlySalary,
    e.CurrencyCode

}
group by
    d.Id,
    d.Description,
    e.CurrencyCode



