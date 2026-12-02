@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Mitarbeiter (Abfrage)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_EMPLOYEEQUERY as select from z00_R_employee
{
    key EmployeeId,
    FirstName,
    LastName,
    DepartmentId,
    
    _Department.Description as DepartmentDescrition,
//    _Department._Assistent.LastName as AssitantName,

      concat_with_space( _Department._Assistent.FirstName, 
                         _Department._Assistent.LastName, 1 ) as AssitantName,
    
    @EndUserText.label: 'EmplyeeRole (Übung 13 )'
    
    case EmployeeId
        when _Department.HeadId then 'H'
        when _Department.AssistantId then 'A'
        else ' '
        end as EmployeeRole,
 
     
      @EndUserText.label: 'Monthly Salary (Übung 13 )'
       
      
      cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      currency_conversion( amount => AnnualSalary, 
                           source_currency => CurrencyCode, 
                           target_currency => $projection.CurrencyCodeUSD, 
                           exchange_rate_date => $session.system_date, error_handling => 'SET_TO_NULL' ) as AnnualSalaryConverted,
                           
      @EndUserText.label: 'Monthly Salary (Übung 14 )'
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      
      cast( ( cast ( $projection.AnnualSalaryConverted as abap.fltp ) / 12.0 ) as abap.curr( 10,2 ) ) as MonthlySalaryConverted,
      
//      CurrencyCode,
      
      division ( dats_days_between( EntryDate, 
                         $session.system_date ), 365, 1 ) as CompanyAffilation,

    /* Associations */
    
    _Department
    
}
