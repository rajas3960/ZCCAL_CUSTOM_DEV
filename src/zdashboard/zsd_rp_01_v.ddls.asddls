@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Dashboard View Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSD_RP_01_V as select from ZAPP03_S_PLAN_ACTUALS
{
    key Actual_CompanyCode,
    key Actual_FiscalPeriod,
    key Actual_FiscalYear,
    key Actual_Plant,
    
    sum(Actual_ConversionQuantity) as Actual_ConversionQuantity,
    Actual_TransactionCurrency,
    @Semantics.amount.currencyCode: 'Actual_TransactionCurrency'
    sum( actual_NetAmount ) as actual_NetAmount,
    sum( SalesECU ) as SalesECU,
   
     sum( plan_TotalAmount ) as plan_TotalAmount,
    sum( plan_Conversion_Qty ) as plan_Conversion_Qty

} group by
 Actual_CompanyCode,
     Actual_FiscalPeriod,
    Actual_FiscalYear,
    Actual_Plant,
    Actual_TransactionCurrency
