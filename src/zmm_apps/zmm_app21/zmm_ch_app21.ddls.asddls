@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PR/SRN Workflow Matrix PV'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZMM_CH_APP21
  provider contract transactional_query
  as projection on ZMM_IH_APP21
{
      @EndUserText.label: 'Company Copde'
      @ObjectModel.text.element: [ 'Ccname' ]
  key Companycode,
      @EndUserText.label: 'Workflow Department'
      @ObjectModel.text.element: [ 'Workflowdes' ]      
  key Wfdepartment,
      @EndUserText.label: 'PR/SRN Created By'
      @ObjectModel.text.element: [ 'Createdbyusername' ]      
  key Createdbyuser,
      @EndUserText.label: 'Company Code Name'
      Ccname,
      @EndUserText.label: 'Created By'
      Createdbyusername,
      @EndUserText.label: 'L1 Approval ID'
      @ObjectModel.text.element: [ 'L1username' ]      
      L1approver,
      @EndUserText.label: 'L1 Name'
      L1username,
      @EndUserText.label: 'L2 Approval ID'
      @ObjectModel.text.element: [ 'L2username' ]            
      L2approver,
      @EndUserText.label: 'L2 Name'
      L2username,
      @ObjectModel.text.element: [ 'PersonFullName' ]                  
      Createdby,
      Createdat,
      Lastchangedby,
      Lastchangedat,
      Workflowdes,
      PersonFullName
}
