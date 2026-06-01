CLASS zcl_zs001_01_test_dmo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ZS001_01_TEST_DMO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    "Entry-Point! Alike:START-OF-SELECTION.
    SELECT *
      FROM /dmo/booking
      INTO TABLE @DATA(lt_data)
      UP TO 10 ROWS.
    out->write( 'Display 10 record:===NEW-Preply=====================' ).
    out->write( lt_data ).

  ENDMETHOD.
ENDCLASS.
