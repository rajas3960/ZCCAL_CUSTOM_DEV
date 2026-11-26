@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Test'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_TEST as select from  I_BillingDocument as A
inner join I_BillingDocumentItem as b on b.CompanyCode = A.CompanyCode
                                     and b.BillingDocument  = A.BillingDocument
  left outer join I_AccountingDocumentJournal( P_Language: $session.system_language ) as c 
                                                       on c.ReferenceDocument = b.BillingDocument
                                                      and c.ReferenceDocumentItem = b.BillingDocExtReferenceDocItem 
                                                      and c.CompanyCode = b.CompanyCode
                                                      and c.Plant       = b.Plant
//                                                      and c.Material   = b.Material
                                                      and c.Ledger = '0L'
                                                      and c.SourceLedger = '0L'                                                    

    left outer join I_ProductUnitsOfMeasure as U 
      on  U.Product = b.Product
      and (U.AlternativeUnit = 'KG' or U.AlternativeUnit = 'KGS' or U.AlternativeUnit = 'kg' or U.AlternativeUnit = 'kgs')      

{
    
    key b.CompanyCode, 
    key b.Plant,
    key  c.FiscalPeriod as FiscalPeriod,
    key  A.FiscalYear   as FiscalYear,
//    key substring(b.BillingDocumentDate, 1, 4) as FiscalYear,
        b.BillingDocumentItem,
        b.BillingDocumentDate as BillingDate,
        b.BillingDocumentType,
        b.BillingDocument,
        b.Product,
        b.BillingDocumentItemText as ProductDescription,
        
        @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
        b.BillingQuantity,
        b.BillingQuantityUnit,
        b.BaseUnit,
        U.QuantityNumerator,
        U.QuantityDenominator,
        U.AlternativeUnit,

        @Semantics.amount.currencyCode: 'TransactionCurrency'
        b.NetAmount,

        b.TransactionCurrency

}
where
      (
          b.CompanyCode = '1000'
      and (
               b.Product = '000000000030000000'
            or b.Product = '000000000020000000'
            or b.Product = '000000000030000380'
            or b.Product = '000000000030000001'
          )
      )
   or (
          b.CompanyCode = '2000'
      and (
               b.Product = '000000000015000001'
            or b.Product = '000000000015000000'
            or b.Product = '000000000015000002'
            or b.Product = '000000000015000003'
          )
      )
   or (
          b.CompanyCode = '3000'
      and (
               b.Product = '000000000030000014'
            or b.Product = '000000000030000015'
            or b.Product = '000000000030000016'
            or b.Product = '000000000030000017'
            or b.Product = '000000000030000018'
            or b.Product = '000000000030000019'
            or b.Product = '000000000030000020'
            or b.Product = '000000000030000021'
            or b.Product = '000000000030000022'
            or b.Product = '000000000030000023'
            or b.Product = '000000000030000024'
            or b.Product = '000000000030000025'
            or b.Product = '000000000030000026'
            or b.Product = '000000000030000027'
            or b.Product = '000000000030000028'
            or b.Product = '000000000030000029'
            or b.Product = '000000000030000030'
            or b.Product = '000000000030000031'
            or b.Product = '000000000030000032'
            or b.Product = '000000000030000033'
            or b.Product = '000000000030000034'
            or b.Product = '000000000030000035'
            or b.Product = '000000000030000036'
            or b.Product = '000000000030000037'
            or b.Product = '000000000030000038'
            or b.Product = '000000000030000039'
            or b.Product = '000000000030000040'
            or b.Product = '000000000030000041'
            or b.Product = '000000000030000042'
            or b.Product = '000000000030000043'
            or b.Product = '000000000030000044'
            or b.Product = '000000000030000045'
            or b.Product = '000000000030000704'
            or b.Product = '000000000030000705'
            or b.Product = '000000000030000706'
            or b.Product = '000000000030000730'
            or b.Product = '000000000030000731'
            or b.Product = '000000000030000732'
            or b.Product = '000000000030000733'
            or b.Product = '000000000030000734'
            or b.Product = '000000000030000735'
          )
      )




//    left outer join I_ProductUnitsOfMeasure as U
//        on  U.Product = B.Material
////        and U.BaseUnit = B.MaterialBaseUnit
//        
//        and U.AlternativeUnit = 'KG'
////        or U.AlternativeUnit = 'KGS'
//
//    left outer join I_ProductDescription as d
//        on d.Product = B.Material
//
//{
//    key B.CompanyCode,
//    key B.FiscalYear,
//    key substring( B.PostingDate, 5, 2 ) as Fiscal_Period,
//    key B.Plant,
//
//        B.PostingDate, 
//        B.Material,
//        B.CompanyCodeCurrency,
//
//    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        B.GoodsReceiptAmountInCoCodeCrcy,
//
//    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
//        B.GoodsReceiptQtyInBaseUnit,
//
//        B.GoodsMovementType,
//        B.MaterialBaseUnit,
//        U.QuantityNumerator,
//        U.QuantityDenominator,
//        U.AlternativeUnit,
////        UC.AlternativeUnit as uc1,
//        U.BaseUnit,
//        d.ProductDescription,
//        B.ManufacturingOrder
//
//}
//where
//(
//       (
//           B.CompanyCode = '1000'
//       and (
//                B.Material = '000000000030000000'
//             or B.Material = '000000000020000000'
//             or B.Material = '000000000030000380'
//             or B.Material = '000000000030000001'
//           )
//       )
//    or (
//           B.CompanyCode = '2000'
//       and (
//                B.Material = '000000000015000001'
//             or B.Material = '000000000015000000'
//             or B.Material = '000000000015000002'
//             or B.Material = '000000000015000003'
//           )
//       )
//    or (
//           B.CompanyCode = '3000'
//
//                 and (
//B.Material = '000000000030000014'
//or B.Material = '000000000030000015'
//or B.Material = '000000000030000016'
//or B.Material = '000000000030000017'
//or B.Material = '000000000030000018'
//or B.Material = '000000000030000019'
//or B.Material = '000000000030000020'
//or B.Material = '000000000030000021'
//or B.Material = '000000000030000022'
//or B.Material = '000000000030000023'
//or B.Material = '000000000030000024'
//or B.Material = '000000000030000025'
//or B.Material = '000000000030000026'
//or B.Material = '000000000030000027'
//or B.Material = '000000000030000028'
//or B.Material = '000000000030000029'
//or B.Material = '000000000030000030'
//or B.Material = '000000000030000031'
//or B.Material = '000000000030000032'
//or B.Material = '000000000030000033'
//or B.Material = '000000000030000034'
//or B.Material = '000000000030000035'
//or B.Material = '000000000030000036'
//or B.Material = '000000000030000037'
//or B.Material = '000000000030000038'
//or B.Material = '000000000030000039'
//or B.Material = '000000000030000040'
//or B.Material = '000000000030000041'
//or B.Material = '000000000030000042'
//or B.Material = '000000000030000043'
//or B.Material = '000000000030000044'
//or B.Material = '000000000030000045'
//or B.Material = '000000000030000704'
//or B.Material = '000000000030000705'
//or B.Material = '000000000030000706'
//or B.Material = '000000000030000730'
//or B.Material = '000000000030000731'
//or B.Material = '000000000030000732'
//or B.Material = '000000000030000733'
//or B.Material = '000000000030000734'
//or B.Material = '000000000030000735'
//           )
//       )
//)
//and (
//       B.GoodsMovementType = '101'
//    or B.GoodsMovementType = '102'
//)
//and B.ManufacturingOrder is not initial






//{
//    key CompanyCode,
//    key Fiscal_Period,
//    key FiscalYear,
//    key Plant,
//    Material,
//    ProductDescription,
//
//    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
//    sum( Quantity ) as Quantity,
//
//    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//    sum( Total_Amount ) as TotalAmount,
//
//    MaterialBaseUnit,
//    CompanyCodeCurrency,
//
//    QuantityNumerator,
//    QuantityDenominator,
//
//    ConversionQuantity,
//
//    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//    cast(
//        case
//            when CompanyCode = '1000'
//            then division(
//                cast( sum( Total_Amount ) as abap.dec(23,5) ),
//                cast( sum( Quantity ) as abap.dec(23,5) ),
//                5
//            )
//            else 0
//        end
//        as abap.dec(23,5)
//    ) as ECU_1000,
//
//    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//    cast(
//        case
//            when CompanyCode = '2000'
//            then division(
//                cast( sum( Total_Amount ) as abap.dec(23,5) ),
//                cast( sum( Quantity ) as abap.dec(23,5) ),
//                5
//            )
//            else 0
//        end
//        as abap.dec(23,5)
//    ) as MTN_2000,
//
//    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//    cast(
//        case
//            when CompanyCode = '3000'
//            then division(
//                cast( sum( Total_Amount ) as abap.dec(23,5) ),
//                cast( sum( Quantity ) as abap.dec(23,5) ),
//                5
//            )
//            else 0
//        end
//        as abap.dec(23,5)
//    ) as NR_3000
//}
//group by
//    CompanyCode,
//    Fiscal_Period,
//    FiscalYear,
//    Plant,
//    Material,
//    ProductDescription,
//    MaterialBaseUnit,
//    CompanyCodeCurrency,
//    QuantityNumerator,
//    QuantityDenominator,
//    ConversionQuantity
