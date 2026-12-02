@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [ #PROJECTION_LIST ],
    extensibility: {
    dataSources: [ 'Employee' ],
    elementSuffix: 'ZEM'
} }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Mitarbeiter Abfrage'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #D,
    sizeCategory: #M,
    dataClass: #MASTER
}
@Metadata.allowExtensions: true
define view entity Z00_C_EMPLOYEEQUERYP
 with parameters
 
     p_target_curr : /dmo/currency_code,
     
     
     @Environment.systemField: #SYSTEM_DATE
     
     p_date  : abap.dats


 as select from z00_R_employee as Employee
{
    key EmployeeId,
    FirstName,
    LastName,
    DepartmentId,
    
    _Department.Description as DepartmentDescrition,
//    _Department._Assistent.LastName as AssitantName,

      concat_with_space( _Department._Assistent.FirstName, 
                         _Department._Assistent.LastName, 1 ) as AssitantName,
    
    
    
    case EmployeeId
        when _Department.HeadId then 'H'
        when _Department.AssistantId then 'A'
        else ' '
        end as EmployeeRole,
 
     
      
       
      
//      cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,
      $parameters.p_target_curr    as CurrencyCode,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      currency_conversion( amount => AnnualSalary, 
                           source_currency => CurrencyCode, 
                           target_currency => $projection.CurrencyCode, 
                           exchange_rate_date => $parameters.p_date, error_handling => 'SET_TO_NULL' ) as AnnualSalaryConverted,
                           
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      
      cast( ( cast ( $projection.AnnualSalaryConverted as abap.fltp ) / 12.0 ) as abap.curr( 10,2 ) ) as MonthlySalaryConverted,
      
//      CurrencyCode,
      
      division ( dats_days_between( EntryDate, 
                         $session.system_date ), 365, 1 ) as CompanyAffilation,

    /* Associations */
    
    _Department
    
}
