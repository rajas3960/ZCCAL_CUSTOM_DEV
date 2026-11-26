@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES SUM1'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_Sales_SUM1 as select from ZAPP03_Sales_SUM
    
  /****** used in
                   ZAPP03_Sales_FINAL
                                      ****/
    
{
    key CompanyCode,
    key FiscalPeriod,
    key FiscalYear,
    key Plant,
    Product,
    BillingDocumentType,
    ProductDescription,
    @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
    Sales_Quantity,
    BillingQuantityUnit,
    BaseUnit,
    QuantityNumerator,
    QuantityDenominator,

@Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
cast(
    case
        when AlternativeUnit = 'KG'
          or AlternativeUnit = 'KGS'
          or AlternativeUnit = 'kg'
          or AlternativeUnit = 'kgs'
        then
            division(
                cast( Sales_Quantity as abap.dec(15,3) ),
                cast( QuantityNumerator as abap.dec(15,3) ),
                5
            )
            * cast( QuantityDenominator as abap.dec(5,0) )
        else
            0
    end
    as abap.dec(23,5)
) as ConversionQuantity,
    TransactionCurrency,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    NetAmount,
    
       @Semantics.amount.currencyCode: 'TransactionCurrency'
    cast(
        case
            when CompanyCode = '1000'
            then division(
                cast(  NetAmount  as abap.dec(23,5) ),
                cast(  Sales_Quantity  as abap.dec(23,5) ),
                5
            )
            else 0
        end
        as abap.dec(23,5)
    ) as ECU_1000,

    @Semantics.amount.currencyCode: 'TransactionCurrency'
    cast(
        case
            when CompanyCode = '2000'
            then division(
                cast(  NetAmount  as abap.dec(23,5) ),
                cast(  Sales_Quantity  as abap.dec(23,5) ),
                5
            )
            else 0
        end
        as abap.dec(23,5)
    ) as MTN_2000,

    @Semantics.amount.currencyCode: 'TransactionCurrency'
    cast(
        case
            when CompanyCode = '3000'
            then division(
                cast( NetAmount  as abap.dec(23,5) ),
                cast( Sales_Quantity  as abap.dec(23,5) ),
                5
            )
            else 0
        end
        as abap.dec(23,5)
    ) as NR_3000

}
