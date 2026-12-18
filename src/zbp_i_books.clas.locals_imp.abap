CLASS lhc_Books DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Books RESULT result.
    METHODS validateBookTitle FOR VALIDATE ON SAVE
      IMPORTING keys FOR Books~validateBookTitle.
    METHODS setAvailability FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Books~setAvailability.

ENDCLASS.

CLASS lhc_Books IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD validateBookTitle.
*--Step 1: Read BookTitle for the given keys
    READ ENTITIES OF zi_books IN LOCAL MODE
        ENTITY books
        FIELDS ( BookTitle )
        WITH CORRESPONDING #( keys )
        RESULT DATA(lt_books).
    LOOP AT lt_books ASSIGNING FIELD-SYMBOL(<lfs_books>).

      IF <lfs_books>-BookTitle IS INITIAL.
        APPEND VALUE #( %tky = <lfs_books>-%tky )
                   TO failed-books.
        APPEND VALUE #( %tky     = <lfs_books>-%tky
                        %msg     = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text     = 'Book title must not be empty' )
                        %element-BookTitle = if_abap_behv=>mk-on )
                      TO reported-books.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.


  METHOD setAvailability.
  "-- Step 1: Read IsAvailable to check if already set
    READ ENTITIES OF zi_books IN LOCAL MODE
      ENTITY books
        FIELDS ( IsAvailable )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_books).

    "-- Step 2: Default IsAvailable to TRUE only if not already set
    MODIFY ENTITIES OF zi_books IN LOCAL MODE
      ENTITY books
        UPDATE FIELDS ( IsAvailable )
        WITH VALUE #( FOR ls_book IN lt_books
                      WHERE ( IsAvailable IS INITIAL )
                      ( %tky        = ls_book-%tky
                        IsAvailable = abap_true ) ).

  ENDMETHOD.

ENDCLASS.
