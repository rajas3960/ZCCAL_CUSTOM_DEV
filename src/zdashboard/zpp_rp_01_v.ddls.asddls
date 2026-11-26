@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Dashboard View Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPP_RP_01_V as select from ZAPP03_Pp_Plan_Actual
{
    key actual_CompanyCode,
    key actual_Fiscal_Period,
    key actual_FiscalYear,
    key actual_Plant,
    @Semantics.amount.currencyCode: 'actual_CompanyCodeCurrency'
    sum(actual_TotalAmount) as actual_TotalAmount,
    actual_MaterialBaseUnit,
    @Semantics.quantity.unitOfMeasure: 'actual_MaterialBaseUnit'
    sum(actual_ConversionQuantity ) as actual_Quantity ,
    actual_CompanyCodeCurrency,
    sum(plan_Quantity ) as plan_Quantity,
    sum(plan_Totalamount ) as plan_Totalamount
  
} group by
   actual_CompanyCode,
     actual_Fiscal_Period,
     actual_FiscalYear,
    actual_Plant,
    actual_MaterialBaseUnit,
    actual_CompanyCodeCurrency
