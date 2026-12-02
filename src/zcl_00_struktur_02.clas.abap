CLASS zcl_00_struktur_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_struktur_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: Begin OF st_adresse,

         street TYPE /dmo/street,
         postal_code TYPE /dmo/postal_code,
         city TYPE /dmo/city,
         country TYPE land1,

         END OF st_adresse.

   DATA adresse TYPE st_adresse.

   adresse-city = 'Göttingen'.
   adresse-postal_code = '37075'.
   adresse-street = 'Schloßallee'.
   adresse-country = 'DE'.

   out->write( adresse ).




  ENDMETHOD.
ENDCLASS.
