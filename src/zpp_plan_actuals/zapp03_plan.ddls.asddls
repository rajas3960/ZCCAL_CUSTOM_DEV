@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Plan'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAPP03_PLAN as select from  zapp03_AP1
       
{
        key plant ,
    key companycode ,
    key fiscalyear ,
    key fiscalperiod ,
    totalamount ,
    conversion_qty ,
   createdby,
   createdat,
   lastchangedby,
   lastchangedate
}
