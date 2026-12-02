CLASS zcl_00_struktur_03 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_struktur_03 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES: Begin OF st_person,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,

         adresse TYPE  z00s_address,

         END OF st_person.

  DATA person TYPE st_person.

    person-vorname = 'Stefan'.
    person-nachname = 'Breidenbach'.

    person-adresse-city = 'Göttingen'.
    person-adresse-postal_code = '37075'.
    person-adresse-street = 'Schloßallee'.
    person-adresse-country = 'DE'.

   out->write( person ).




  ENDMETHOD.
ENDCLASS.
