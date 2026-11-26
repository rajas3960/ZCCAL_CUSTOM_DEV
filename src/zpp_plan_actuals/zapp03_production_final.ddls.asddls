@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Final'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]
define view entity ZAPP03_Production_Final as select from ZAPP03_PROD_SUM1
{
    key CompanyCode,
    key Fiscal_Period,
    key FiscalYear,
    key Plant,
    Material,
    ProductDescription,

    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
    sum( Quantity ) as Quantity,

    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    sum( Total_Amount ) as TotalAmount,
    AlternativeUnit,
    MaterialBaseUnit,
    CompanyCodeCurrency,
 
    QuantityNumerator,
    QuantityDenominator,

    sum(ConversionQuantity ) as ConversionQuantity


}
group by
    CompanyCode,
    Fiscal_Period,
    FiscalYear,
    Plant,
    Material,
    ProductDescription,
    AlternativeUnit,
    MaterialBaseUnit,
    CompanyCodeCurrency,
    QuantityNumerator,
    QuantityDenominator
//    ConversionQuantity
    
    


