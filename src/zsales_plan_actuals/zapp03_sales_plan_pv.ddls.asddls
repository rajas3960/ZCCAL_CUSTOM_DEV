@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES PLAN PV'
@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true
define root view entity ZAPP03_SALES_PLAN_PV provider contract transactional_query
  as projection on ZAPP03_SALES_PLAN
{
    key plant,
    key companycode,
    key fiscalyear,
    key fiscalperiod,
    quantity,
    totalamount,
    conversion_qty,
    createdby,
    createdat,
    lastchangedby,
    lastchangedate
}
