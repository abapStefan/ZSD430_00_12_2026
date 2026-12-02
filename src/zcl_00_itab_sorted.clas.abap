CLASS zcl_00_itab_sorted DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_itab_sorted IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA t_con TYPE z00t_flights.
   DATA con LIKE LINE OF t_con.

  out->write( 'Hier die Ausgabe in Datenbanksortierung' ).
    out->write( '---------------------------------------' ).

  SELECT *
    FROM /dmo/flight
    WHERE carrier_id = 'LH'
    INTO TABLE @DATA(con1).

    out->write( con1 ).
    out->write( '---------------------------------------' ).


    out->write( 'Hier die Ausgabe nach der Sortierung meiner ITAB' ).
    out->write( '---------------------------------------' ).

    SELECT *
    FROM /dmo/flight
    WHERE carrier_id = 'LH'
    INTO TABLE @t_con.

    out->write( t_con ).



  ENDMETHOD.
ENDCLASS.
