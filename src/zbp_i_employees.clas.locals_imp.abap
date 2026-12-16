CLASS lhc_ZI_EMPLOYEES DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR employees RESULT result.
    METHODS validatedepartment FOR VALIDATE ON SAVE
      IMPORTING keys FOR employees~validatedepartment.
    METHODS setjoiningdate FOR DETERMINE ON MODIFY
      IMPORTING keys FOR employees~setjoiningdate.

ENDCLASS.

CLASS lhc_ZI_EMPLOYEES IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD validateDepartment.
"-- Step 1: Read the Department field for the given keys
    READ ENTITIES OF zi_employees IN LOCAL MODE
      ENTITY employees
        FIELDS ( Department )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_employees).
"-- Step 2: Check if Department is initial (empty)
 LOOP AT lt_employees ASSIGNING FIELD-SYMBOL(<lfs_emp>).
    IF <lfs_emp>-department IS INITIAL.
"-- Report as failed instance
        APPEND VALUE #( %tky = <lfs_emp>-%tky )
               TO failed-employees.
 "-- Report the error message with field highlight
        APPEND VALUE #( %tky   = <lfs_emp>-%tky
                        %msg   = new_message_with_text(
                                 severity = if_abap_behv_message=>severity-error
                                 text     = 'Department must not be empty' )
                                  %element-Department = if_abap_behv=>mk-on )
                        TO reported-employees.
    ENDIF.
 ENDLOOP.
  ENDMETHOD.

  METHOD setJoiningDate.
  "-- Step 1: Read JoiningDate to check if it is already set
    READ ENTITIES OF zi_employees IN LOCAL MODE
      ENTITY employees
        FIELDS ( JoiningDate )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_employees).
 "-- Step 2: Set JoiningDate to today's date ONLY if it was left empty
    MODIFY ENTITIES OF zi_employees IN LOCAL MODE
      ENTITY employees
        UPDATE FIELDS ( JoiningDate )
        WITH VALUE #( FOR ls_employee IN lt_employees
                      WHERE ( JoiningDate IS INITIAL )
                      ( %tky  = ls_employee-%tky
                        JoiningDate = cl_abap_context_info=>get_system_date( ) ) ).

  ENDMETHOD.

ENDCLASS.
