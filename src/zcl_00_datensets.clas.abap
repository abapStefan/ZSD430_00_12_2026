CLASS zcl_00_datensets DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_datensets IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Order By (nicht unterstützt in CDS Views)

*  SELECT
*   FROM /dmo/customer
*   FIELDS customer_id,
*          last_name,
*          first_name
*
*   ORDER BY first_name
*
*          INTO TABLE @DATA(result).
*
*    out->write( result ).

** Distinct

*    SELECT
*   FROM /dmo/customer
*   FIELDS  DISTINCT
**          customer_id,
*          last_name,
*          first_name
*
* ORDER BY last_name
*
*          INTO TABLE @DATA(result).
*
*    out->write( result ).

** Aggregation

*   SELECT FROM /dmo/connection
*        FIELDS
*                  MAX( distance ) as Maximum,
*                  MIN( distance ) as Minimum,
*                  SUM( distance ) as total,
*                  Count( * ) AS count_all,
*                  count( distinct airport_from_id ) as count_dist,
*                  AVG( distance ) as average
*
*          INTO TABLE @DATA(result).
*
*     out->write( result ).

** Group By

SELECT FROM /dmo/connection
        FIELDS carrier_id,
                  MAX( distance ) as Maximum,
                  MIN( distance ) as Minimum,
                  SUM( distance ) as total,
                  Count( * ) AS count_all


    GROUP BY carrier_id

          INTO TABLE @DATA(result).

     out->write( result ).



  ENDMETHOD.
ENDCLASS.
