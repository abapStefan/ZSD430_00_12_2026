CLASS zcl_00_code_pushdown DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_CODE_PUSHDOWN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    SELECT
*    FROM /dmo/flight
*    FIELDS carrier_id, connection_id, flight_date,
*
*       seats_max - seats_occupied as seats_free
*
*    INTO TABLE @DATA(result).
*
*
*    out->write( result ).

   SELECT FROM z00_sql_kapsel
       FIELDS CarrierId, ConnectionId, FlightDate, seats_free

           INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
