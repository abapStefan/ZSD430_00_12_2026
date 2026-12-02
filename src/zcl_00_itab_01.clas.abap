CLASS zcl_00_itab_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_itab_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES: Begin OF st_person_deep,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,

         adresse TYPE  z00t_addresses,

         END OF st_person_deep.

  DATA person TYPE st_person_deep.

  DATA person2 TYPE z00s_person.

    person-vorname = 'Stefan'.
    person-nachname = 'Breidenbach'.



   out->write( person ).




  ENDMETHOD.
ENDCLASS.
