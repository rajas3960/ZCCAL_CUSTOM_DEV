@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES PLAN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAPP03_SALES_PLAN as select from zapp03_sd_tb
{
    key plant ,
    key companycode ,
    key fiscalyear ,
    key fiscalperiod ,
    quantity ,
    conversion_qty,
    totalamount ,
    createdby ,
    createdat ,
    lastchangedby ,
    lastchangedate 
}
