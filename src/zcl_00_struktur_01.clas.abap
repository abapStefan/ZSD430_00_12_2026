CLASS zcl_00_struktur_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_struktur_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: Begin OF st_name,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,

         END OF st_name.

  DATA name TYPE st_name.

    name-vorname = 'Stefan'.
    name-nachname = 'Breidenbach'.

  DATA name2 TYPE z00s_name.

    name2-vorname = 'Rita'.
    name2-nachname = 'Breidenbach'.

  out->write( Name ).
  out->write( Name2 ).


  ENDMETHOD.
ENDCLASS.
