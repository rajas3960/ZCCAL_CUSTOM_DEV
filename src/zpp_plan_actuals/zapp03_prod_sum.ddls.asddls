@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Products Sum'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_Prod_SUM 
     as select from ZAPP03_Products
{
    key CompanyCode,
    key Fiscal_Period,
    key FiscalYear, 
    key Plant,
    Material,
    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
    @Aggregation.default: #SUM
    sum( GoodsReceiptQtyInBaseUnit ) as Quantity,

    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    @Aggregation.default: #SUM
    sum( GoodsReceiptAmountInCoCodeCrcy ) as Total_Amount,
    BaseUnit,
    MaterialBaseUnit,
    CompanyCodeCurrency,
    ManufacturingOrder,
    ProductDescription,
    GoodsMovementType, 
    QuantityNumerator,
    QuantityDenominator,
    AlternativeUnit
    
        
}
group by
    CompanyCode,
    Fiscal_Period,
    FiscalYear,
    Plant,
    Material,
    BaseUnit,
    MaterialBaseUnit,
    ProductDescription,
    CompanyCodeCurrency,
    QuantityNumerator,
    ManufacturingOrder,
    GoodsMovementType,
    AlternativeUnit,
    QuantityDenominator;


