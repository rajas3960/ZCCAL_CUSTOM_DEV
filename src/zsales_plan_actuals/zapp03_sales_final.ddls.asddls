@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Final'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZAPP03_Sales_FINAL as select from ZAPP03_Sales_SUM1

 /*************** used in   ZAPP03_Sales_FINAL2 ******/

{
    key CompanyCode,
    key FiscalPeriod ,  
    key FiscalYear   , 
    key Plant,
       Product,
//    BillingDocumentType,
    ProductDescription,
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
   sum( Sales_Quantity) as SALES_QUANTITY,
//    BillingQuantityUnit,
    BaseUnit,
    QuantityNumerator,
    QuantityDenominator,
   sum( ConversionQuantity ) as ConversionQuantity,
    TransactionCurrency,
    sum(ECU_1000) as ECU_1000,
   sum( MTN_2000 ) as MTN_2000,
    sum(NR_3000) as NR_3000,
        @Semantics.amount.currencyCode: 'TransactionCurrency'
   sum( NetAmount) as NetAmount
}

group by
CompanyCode,
FiscalPeriod,
FiscalYear,
Plant,
Product,
BillingDocumentType,
ProductDescription,
Sales_Quantity,
BillingQuantityUnit,
    BaseUnit,
    QuantityNumerator,
    QuantityDenominator,
    TransactionCurrency
