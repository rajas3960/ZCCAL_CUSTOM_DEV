@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PR/SRN Workflow Matrix RV'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_IH_APP21
  as select from zmm_app21_db
    association [1..1] to ZMM_DEPT_VH as _Vhtype on $projection.Wfdepartment = _Vhtype.value_low
    association [1..1] to I_BusinessUserVH as _User on $projection.Createdby = _User.UserID    
{
  key companycode       as Companycode,
  key wfdepartment      as Wfdepartment,
  key createdbyuser     as Createdbyuser,
      ccname            as Ccname,
      createdbyusername as Createdbyusername,
      l1approver        as L1approver,
      l1username        as L1username,
      l2approver        as L2approver,
      l2username        as L2username,
      @Semantics.user.createdBy: true
      createdby         as Createdby,
      @Semantics.systemDateTime.createdAt: true
      createdat         as Createdat,
      @Semantics.user.lastChangedBy: true
      lastchangedby     as Lastchangedby,
      @Semantics.systemDateTime.lastChangedAt: true
      lastchangedat     as Lastchangedat,
      _Vhtype.text      as Workflowdes,
      _User.PersonFullName as PersonFullName
}
