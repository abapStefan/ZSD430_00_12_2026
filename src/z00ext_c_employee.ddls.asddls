extend view entity Z00_C_EMPLOYEEQUERYP with 
association [1..1] to I_Country as _ZZCountryZem
    on $projection.zzCountryZem = _ZZCountryZem.Country

{
    Employee.zzTitlezem,
    Employee.zzCountryZem,
    
    concat_with_space( Employee.FirstName ,
                       Employee.LastName, 1 ) as ZZFullNameZem,
                       
    _ZZCountryZem.IsEuropeanUnionMember  as ZZEUBasedZem
}
