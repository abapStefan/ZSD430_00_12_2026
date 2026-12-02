CLASS zcl_00_parameters_abap DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_parameters_abap IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(demo) = cl_abap_context_info=>get_system_date(  ).   "  Host Variable

* SELECT FROM z00_c_employeequeryp( p_date = '20261127', p_target_curr = 'JPY' )  " Mit Literalen

*   SELECT FROM z00_c_employeequeryp( p_date = @demo, p_target_curr = 'USD' )     " Mit Hostvariablen

*  SELECT FROM z00_c_employeequeryp( p_date = @( cl_abap_context_info=>get_system_date(  ) ), p_target_curr = 'USD' )  " Mit Hostausdrücken



   SELECT FROM z00_c_employeequeryp( p_target_curr = 'JPY' )

   FIELDS EmployeeId,
          FirstName,
          LastName,
          DepartmentDescrition,
          AssitantName,
          \_Department\_Head-LastName AS HeadName,
          MonthlySalaryConverted,
          CurrencyCodeUSD,
          CompanyAffilation

          INTO TABLE @DATA(result).

          out->write( result ).



  ENDMETHOD.
ENDCLASS.
