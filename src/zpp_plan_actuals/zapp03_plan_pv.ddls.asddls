@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Plan Projection'
@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true
define root view entity ZAPP03_PLAN_PV provider contract transactional_query
  as projection on ZAPP03_PLAN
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
