CLASS zcl_00_arithm_ausdruecke DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_arithm_ausdruecke IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT FROM /dmo/flight
    FIELDS carrier_id, connection_id, flight_date,

          seats_max - seats_occupied AS seats_free,

          ( CAST( seats_occupied AS FLTP )
           * CAST( 100 AS FLTP )
          ) / CAST( seats_max AS FLTP ) AS percentage_fltp

     INTO TABLE @DATA(result).

    out->write( result ).
    .

  ENDMETHOD.
ENDCLASS.
