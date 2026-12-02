CLASS zcl_00_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_intro IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

     DATA name TYPE zcl_00_vehicle=>fs_attribute.

     DATA sitz TYPE zcl_00_bus=>fs_attribute.

     DATA employee_id  TYPE  z00employ-employee_id.

     DATA strukt TYPE Z00s_admin_fields-some_fields.

     DATA var TYPE /lrn/s4d430_ind_delem.

     DATA var2 TYPE /lrn/s4d430_ind_struct.

     DATA var3 TYPE /lrn/s4d430_ind_ttype.

     DATA var4 TYPE /lrn/s4d430_ind.

     DATA var5 TYPE /LRN/S4D430_IND_CDS_View.

     SELECT FROM /LRN/S4D430_IND_CDS_View
        FIELDS *
        INTO TABLE @DATA(result).

     DATA preis TYPE /dmo/flight_price.

     preis = '123456789012345.08'.

    out->write( preis ).



  ENDMETHOD.
ENDCLASS.
