CLASS zcl_zs001_01_test_dmo_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    METHODS: data_display IMPORTING
                            io_out TYPE REF TO if_oo_adt_classrun_out.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ZS001_01_TEST_DMO_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    "START-OF-SELECTION.

    SELECT *
      FROM /dmo/booking
      INTO TABLE @DATA(lt_data)
      UP TO 10 ROWS.

    out->write( 'Display 10 record:========================' ).
    out->write( lt_data ).

    SELECT * FROM /dmo/booking INTO TABLE @DATA(lt_data2) UP TO 5 ROWS.
    out->write( 'Display 5 record:------------------------' ).

    out->write( lt_data2 ).


  ENDMETHOD.


  METHOD data_display.

    SELECT * FROM /dmo/booking INTO TABLE @DATA(lt_data2) UP TO 5 ROWS.
    io_out->write( lt_data2 ).
  ENDMETHOD.
ENDCLASS.
