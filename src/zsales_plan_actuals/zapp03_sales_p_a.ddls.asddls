@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Plan & Actualls'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]
define view entity ZAPP03_SALES_P_A as select from ZAPP03_S_PLAN_ACTUALS
{
    key Actual_CompanyCode,
    key Actual_FiscalPeriod,
    key Actual_FiscalYear,
    key Actual_Plant,

    @Semantics.quantity.unitOfMeasure: 'actual_BaseUnit'
    Actual_Sales_Quantity,
    Actual_BaseUnit,
    Actual_ConversionQuantity,
    Actual_TransactionCurrency,
     @Semantics.amount.currencyCode: 'actual_TransactionCurrency'
    actual_NetAmount,
     plan_Plant,
    plan_CompanyCode,
    plan_FiscalYear,
     plan_FiscalPeriod,
    plan_Quantity,
    plan_TotalAmount,

    plan_CreatedBy,
    plan_CreatedAt,
    plan_LastChangedBy,
    plan_LastChangedAt
}
