@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Total Products'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_Products as select from I_GoodsMovementCube as B

left outer join I_ProductUnitsOfMeasure as U
        on  U.Product = B.Material
        and (U.AlternativeUnit = 'KG' or U.AlternativeUnit = 'KGS' or U.AlternativeUnit = 'kg' or U.AlternativeUnit = 'kgs')

    left outer join I_ProductDescription as d
        on d.Product = B.Material

{
    key B.CompanyCode,
//    key B.FiscalYear,
    key cast( B.FiscalYear as abap.char(4) ) as FiscalYear,
    key substring( B.FiscalYearPeriod, 6, 2 ) as Fiscal_Period,
    key B.Plant,

        B.PostingDate, 
        B.Material,
        B.CompanyCodeCurrency,

    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        B.GoodsReceiptAmountInCoCodeCrcy,

    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
        B.GoodsReceiptQtyInBaseUnit,

        B.GoodsMovementType,
        B.MaterialBaseUnit,
        U.QuantityNumerator,
        U.QuantityDenominator,
        U.AlternativeUnit,
        U.BaseUnit,
        d.ProductDescription,
        B.ManufacturingOrder

}
where
(
       (
           B.CompanyCode = '1000'
       and (
                B.Material = '000000000030000000'
             or B.Material = '000000000020000000'
             or B.Material = '000000000030000380'
             or B.Material = '000000000030000001'
           )
       )
    or (
           B.CompanyCode = '2000'
       and (
                B.Material = '000000000015000001'
             or B.Material = '000000000015000000'
             or B.Material = '000000000015000002'
             or B.Material = '000000000015000003'
           )
       )
    or (
           B.CompanyCode = '3000'

                 and (
B.Material = '000000000030000014'
or B.Material = '000000000030000015'
or B.Material = '000000000030000016'
or B.Material = '000000000030000017'
or B.Material = '000000000030000018'
or B.Material = '000000000030000019'
or B.Material = '000000000030000020'
or B.Material = '000000000030000021'
or B.Material = '000000000030000022'
or B.Material = '000000000030000023'
or B.Material = '000000000030000024'
or B.Material = '000000000030000025'
or B.Material = '000000000030000026'
or B.Material = '000000000030000027'
or B.Material = '000000000030000028'
or B.Material = '000000000030000029'
or B.Material = '000000000030000030'
or B.Material = '000000000030000031'
or B.Material = '000000000030000032'
or B.Material = '000000000030000033'
or B.Material = '000000000030000034'
or B.Material = '000000000030000035'
or B.Material = '000000000030000036'
or B.Material = '000000000030000037'
or B.Material = '000000000030000038'
or B.Material = '000000000030000039'
or B.Material = '000000000030000040'
or B.Material = '000000000030000041'
or B.Material = '000000000030000042'
or B.Material = '000000000030000043'
or B.Material = '000000000030000044'
or B.Material = '000000000030000045'
or B.Material = '000000000030000704'
or B.Material = '000000000030000705'
or B.Material = '000000000030000706'
or B.Material = '000000000030000730'
or B.Material = '000000000030000731'
or B.Material = '000000000030000732'
or B.Material = '000000000030000733'
or B.Material = '000000000030000734'
or B.Material = '000000000030000735'
           )
       )
)
and (
       B.GoodsMovementType = '101'
    or B.GoodsMovementType = '102'
)
and B.ManufacturingOrder is not initial

