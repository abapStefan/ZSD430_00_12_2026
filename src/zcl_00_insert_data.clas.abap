CLASS zcl_00_insert_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_insert_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  INSERT z00testemploy FROM @( VALUE #( employee_id = '000001' ) ).
     out->write(  |Datenbanktabelle wurde mit einem Eintrag befüllt| ).

  ENDMETHOD.
ENDCLASS.
