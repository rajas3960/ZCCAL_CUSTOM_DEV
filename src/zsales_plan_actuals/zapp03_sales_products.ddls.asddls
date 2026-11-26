@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Products'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZAPP03_Sales_Products as select from I_BillingDocument as A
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
    key substring( A.BillingDocumentDate, 5, 2 ) as FiscalPeriod,
    key substring( A.BillingDocumentDate, 1, 4 ) as FiscalYear,
//        substring( A.BillingDocumentDate, 5, 2 ) as BillingDate,
        b.BillingDocumentItem,
        A.BillingDocumentDate as BillingDate,
        b.BillingDocumentType,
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




