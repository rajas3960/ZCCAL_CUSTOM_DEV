@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES SUM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_Sales_SUM as select from ZAPP03_Sales_Products

  /* ********* used in 
                        ZAPP03_Sales_SUM1 
                                           ************/

{

 key CompanyCode,
 key FiscalPeriod,
 key FiscalYear,
 key Plant,
  Product,
  BillingDocumentType,
 ProductDescription, 
 @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
 sum(BillingQuantity)  as Sales_Quantity,
 BillingQuantityUnit,
 BaseUnit,
 QuantityNumerator,
 QuantityDenominator,
 AlternativeUnit,
 TransactionCurrency,
 @Semantics.amount.currencyCode: 'TransactionCurrency'
 NetAmount
 
}
group by
CompanyCode,
    FiscalPeriod,
    FiscalYear,
    Plant,
    Product,
     BillingDocumentType, 
    BillingQuantityUnit, 
    BaseUnit,
    TransactionCurrency,
     ProductDescription,
     AlternativeUnit,
    QuantityNumerator,
    QuantityDenominator,
    NetAmount
