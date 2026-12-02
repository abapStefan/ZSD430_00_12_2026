CLASS zcl_00_struktur_05 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_struktur_05 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF st_person_nested,

             Vorname  TYPE /dmo/first_name,
             Nachname TYPE /dmo/last_name.

             INCLUDE TYPE  z00s_address AS %tky.   " Oder Benannte Struktur


  TYPES END OF st_person_nested.

    DATA person TYPE st_person_nested.

    person-vorname = 'Stefan'.
    person-nachname = 'Breidenbach'.

    person-city = 'Göttingen'.
    person-%tky-postal_code = '37075'.     " Sowohl über die Struct oder aber auch mit dem Benannten Include
    person-street = 'Schloßallee'.
    person-country = 'DE'.

    out->write( person ).




  ENDMETHOD.
ENDCLASS.
