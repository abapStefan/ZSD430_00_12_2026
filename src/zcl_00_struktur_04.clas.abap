CLASS zcl_00_struktur_04 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_struktur_04 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF st_person_nested,

             Vorname  TYPE /dmo/first_name,
             Nachname TYPE /dmo/last_name.

             INCLUDE TYPE  z00s_address.


  TYPES END OF st_person_nested.

    DATA person TYPE st_person_nested.

    person-vorname = 'Stefan'.
    person-nachname = 'Breidenbach'.

    person-city = 'Göttingen'.
    person-postal_code = '37075'.
    person-street = 'Schloßallee'.
    person-country = 'DE'.

    out->write( person ).




  ENDMETHOD.
ENDCLASS.
