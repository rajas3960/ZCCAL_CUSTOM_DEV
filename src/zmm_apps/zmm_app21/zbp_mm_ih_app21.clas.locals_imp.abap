CLASS lhc_zmm_ih_app21 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      keys REQUEST requested_features FOR zmm_ih_app21 RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR zmm_ih_app21 RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR zmm_ih_app21 RESULT result.

    METHODS head_modify FOR DETERMINE ON SAVE
       keys FOR zmm_ih_app21~head_modify.
    METHODS modify FOR DETERMINE ON MODIFY
      keys FOR zmm_ih_app21~modify.

ENDCLASS.

CLASS lhc_zmm_ih_app21 IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD head_modify.

*  READ ENTITIES OF zmm_ih_app21 IN LOCAL MODE
*  ENTITY zmm_ih_app21
*  ALL FIELDS WITH CORRESPONDING #( keys )
*  RESULT DATA(lt_head)
*  FAILED DATA(lt_failed).
*
*  DATA(ls_head) = VALUE #( lt_head[ 1 ] OPTIONAL  ).
*
*        SELECT UserID,PersonFullName
*        FROM I_BusinessUserVH WITH PRIVILEGED ACCESS
*        WHERE UserID is NOT INITIAL
*        INTO TABLE @DATA(lt_user).
*
*        DATA(lv_crusername) = VALUE #( lt_user[ userid = ls_head-Createdbyuser ]-PersonFullName OPTIONAL ).
*        DATA(lv_l1name) = VALUE #( lt_user[ userid = ls_head-L1approver ]-PersonFullName OPTIONAL ).
*        DATA(lv_l2name) = VALUE #( lt_user[ userid = ls_head-L2approver ]-PersonFullName OPTIONAL ).
*
*        if ls_head-Companycode is NOT INITIAL.
*            SELECT SINGLE CompanyCode,CompanyCodeName
*                    FROM I_CompanyCodeVH WITH PRIVILEGED ACCESS
*                    WHERE CompanyCode = @ls_head-Companycode
*                    INTO @DATA(ls_ccname).
*        ENDIF.
*
*        if ls_head-Companycode is NOT INITIAL.
*
*                MODIFY ENTITIES OF zmm_ih_app21 IN LOCAL MODE
*                ENTITY zmm_ih_app21
*                UPDATE
*                FIELDS ( Ccname Createdbyusername L1username L2username )
*                WITH VALUE #(  FOR key IN keys
*                               ( %tky = ls_head-%tky
*                                 Ccname = ls_ccname-CompanyCodeName
*                                 Createdbyusername = lv_crusername
*                                 L1username = lv_l1name
*                                 L2username = lv_l2name
*
*                                %control-Ccname = if_abap_behv=>mk-on
*                                %control-Createdbyusername = if_abap_behv=>mk-on
*                                %control-L1username = if_abap_behv=>mk-on
*                                %control-L2username = if_abap_behv=>mk-on
*
*                                 ) ).
*
*            ENDIF.
  ENDMETHOD.

  METHOD modify.
  READ ENTITIES OF zmm_ih_app21 IN LOCAL MODE
  ENTITY zmm_ih_app21
  ALL FIELDS WITH CORRESPONDING #( keys )
  RESULT DATA(lt_head)
  FAILED DATA(lt_failed).

  DATA(ls_head) = VALUE #( lt_head[ 1 ] OPTIONAL  ).

        SELECT UserID,PersonFullName
        FROM I_BusinessUserVH WITH PRIVILEGED ACCESS
        WHERE UserID is NOT INITIAL
        INTO TABLE @DATA(lt_user).

        DATA(lv_crusername) = VALUE #( lt_user[ userid = ls_head-Createdbyuser ]-PersonFullName OPTIONAL ).
        DATA(lv_l1name) = VALUE #( lt_user[ userid = ls_head-L1approver ]-PersonFullName OPTIONAL ).
        DATA(lv_l2name) = VALUE #( lt_user[ userid = ls_head-L2approver ]-PersonFullName OPTIONAL ).

        if ls_head-Companycode is NOT INITIAL.
            SELECT SINGLE CompanyCode,CompanyCodeName
                    FROM I_CompanyCodeVH WITH PRIVILEGED ACCESS
                    WHERE CompanyCode = @ls_head-Companycode
                    INTO @DATA(ls_ccname).
        ENDIF.

        if ls_head-Companycode is NOT INITIAL.

                MODIFY ENTITIES OF zmm_ih_app21 IN LOCAL MODE
                ENTITY zmm_ih_app21
                UPDATE
                FIELDS ( Ccname Createdbyusername L1username L2username )
                WITH VALUE #(  FOR key IN keys
                               ( %tky = ls_head-%tky
                                 Ccname = ls_ccname-CompanyCodeName
                                 Createdbyusername = lv_crusername
                                 L1username = lv_l1name
                                 L2username = lv_l2name

                                %control-Ccname = if_abap_behv=>mk-on
                                %control-Createdbyusername = if_abap_behv=>mk-on
                                %control-L1username = if_abap_behv=>mk-on
                                %control-L2username = if_abap_behv=>mk-on

                                 ) ).

            ENDIF.

  ENDMETHOD.

ENDCLASS.
