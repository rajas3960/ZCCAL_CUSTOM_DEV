@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Final2'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]
define view entity ZAPP03_Sales_FINal2 as select from ZAPP03_Sales_FINAL

     /************ used in   ZAPP03_S_PLAN_ACTUALS  *******/

{

key CompanyCode,
key FiscalPeriod,
key FiscalYear,
key Plant,
Product,
ProductDescription,
@Semantics.quantity.unitOfMeasure: 'BaseUnit'
SALES_QUANTITY,
BaseUnit,
QuantityNumerator,
QuantityDenominator,
ConversionQuantity,
//ECU_QUANTITY,
//MTN_QUANTITY,
//NR_QUANTITY,
//ECU_AMOUNT,
//MTN_AMOUNT,
//NR_AMOUNT,
TransactionCurrency,
ECU_1000,
MTN_2000,
NR_3000,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    NetAmount,
    
    cast( NetAmount as abap.dec( 15, 2 ) )as NetAmount1,

cast(
    case
        when coalesce( $projection.conversionquantity, 0 ) = 0
            then 0
        else
            cast(
                coalesce( $projection.NetAmount1, 0 )
                as abap.dec( 15, 2 )
            )
            /
            cast(
                $projection.conversionquantity
                as abap.dec( 10, 3 )
            )
    end
    as abap.dec( 23, 5 )
) as SalesECU

}
