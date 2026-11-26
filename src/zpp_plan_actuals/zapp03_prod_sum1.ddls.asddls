@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Products Sum 1'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_PROD_SUM1 as select from ZAPP03_Prod_SUM
{
 key CompanyCode,
key Fiscal_Period,
key FiscalYear,
key Plant,
Material,
@Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
Quantity,

@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Total_Amount,
BaseUnit, 
MaterialBaseUnit,
CompanyCodeCurrency,
ManufacturingOrder,
GoodsMovementType,
ProductDescription,
QuantityNumerator,
QuantityDenominator,
AlternativeUnit,


@Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
cast(
    case
        when AlternativeUnit = 'KG'
          or AlternativeUnit = 'KGS'
          or AlternativeUnit = 'kg'
          or AlternativeUnit = 'kgs'
        then
            division(
                cast( Quantity as abap.dec(15,3) ),
                cast( QuantityNumerator as abap.dec(15,3) ),
                5
            )
            * cast( QuantityDenominator as abap.dec(5,0) )
        else
            0
    end
    as abap.dec(23,5)
) as ConversionQuantity

}

