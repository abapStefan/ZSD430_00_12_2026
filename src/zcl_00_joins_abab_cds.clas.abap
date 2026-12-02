CLASS zcl_00_joins_abab_cds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_joins_abab_cds IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

** INNER JOIN
*
*   SELECT FROM /dmo/carrier as a
*   INNER JOIN /dmo/connection as c
*      ON a~carrier_id = c~carrier_id
*
*   FIELDS
*          a~carrier_id,
*          c~connection_id as connection,
*          name,
*          airport_from_id,
*          airport_to_id
*
*      INTO TABLE @DATA(result).
*
*    out->write( result ).

** UNION

   SELECT FROM /dmo/i_carrier
       FIELDS
       'Airline' AS type,
        AirlineID as ID,
        NAME

     where CurrencyCode = 'GBP'

   UNION ALL

     SELECT FROM /dmo/i_airport

        FIELDS
           'Airport' AS type,
           AirportID as ID,
           name

     WHERE CITY = 'London'

    INTO TABLE @DATA(result).

    out->write( result ).
  ENDMETHOD.
ENDCLASS.
