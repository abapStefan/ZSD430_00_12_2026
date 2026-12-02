CLASS zcl_00_datumsverab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_00_datumsverab IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   SELECT FROM /dmo/travel
   FIELDS customer_id, begin_date, end_date,

   is_valid( begin_date ) AS valid,
   add_days( begin_date , 7 ) AS add_7_days,
   days_between( begin_date, end_date ) AS duration,

   extract_month( begin_date ) AS Month,
   weekday( begin_date  ) AS WeekDay

   INTO TABLE @DATA(result).

   out->write( result ).
  ENDMETHOD.
ENDCLASS.
