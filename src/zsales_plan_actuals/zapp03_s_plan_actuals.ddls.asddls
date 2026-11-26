@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES PLAN & ACTUALLS'
@Metadata.ignorePropagatedAnnotations: true


//@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]

define view entity ZAPP03_S_PLAN_ACTUALS as select from 
   ZAPP03_Sales_FINal2 as A 
   left outer join ZAPP03_SALES_PLAN as B on B.plant   = A.Plant
                                         and B.companycode  = A.CompanyCode
                                         and B.fiscalyear   = A.FiscalYear
                                         and B.fiscalperiod = A.FiscalPeriod 
{
   

      key  A.CompanyCode          as Actual_CompanyCode,
      key  A.FiscalPeriod         as Actual_FiscalPeriod,
      key  A.FiscalYear           as Actual_FiscalYear,
      key  A.Plant                as Actual_Plant,
        @Semantics.quantity.unitOfMeasure: 'actual_BaseUnit'
        A.SALES_QUANTITY       as Actual_Sales_Quantity,
        A.BaseUnit             as Actual_BaseUnit,
        A.ConversionQuantity   as Actual_ConversionQuantity,
        A.TransactionCurrency  as Actual_TransactionCurrency,

        @Semantics.amount.currencyCode: 'actual_TransactionCurrency'
        A.NetAmount            as actual_NetAmount,
        A.SalesECU,
        B.plant                as plan_Plant,
        B.companycode          as plan_CompanyCode,
        B.fiscalyear           as plan_FiscalYear,
        B.fiscalperiod         as plan_FiscalPeriod,
        B.quantity             as plan_Quantity,
        B.totalamount          as plan_TotalAmount,
        B.conversion_qty       as plan_Conversion_Qty,
        B.createdby            as plan_CreatedBy,
        B.createdat            as plan_CreatedAt,
        B.lastchangedby        as plan_LastChangedBy,
        B.lastchangedate       as plan_LastChangedAt
}
