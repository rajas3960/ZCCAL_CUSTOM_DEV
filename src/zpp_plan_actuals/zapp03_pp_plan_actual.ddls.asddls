@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Plan & Actualls'
@Metadata.ignorePropagatedAnnotations: true


@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]

define view entity ZAPP03_Pp_Plan_Actual as select from 
         ZAPP03_Production_Final as A
        left outer join ZAPP03_PLAN as B on B.plant   = A.Plant
                                         and B.companycode  = A.CompanyCode
                                         and B.fiscalyear   = A.FiscalYear
                                         and B.fiscalperiod = A.Fiscal_Period 
       
{ 
 
     key A.CompanyCode          as actual_CompanyCode,
     key A.Fiscal_Period        as actual_Fiscal_Period,
     key A.FiscalYear           as actual_FiscalYear,
     key A.Plant                as actual_Plant,
      A.Material             as actual_Material,
      @Semantics.amount.currencyCode: 'actual_CompanyCodeCurrency'
      A.TotalAmount          as actual_TotalAmount,
      A.MaterialBaseUnit     as actual_MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'actual_MaterialBaseUnit'
      A.Quantity             as actual_Quantity,
      A.CompanyCodeCurrency  as actual_CompanyCodeCurrency,
      A.ConversionQuantity   as actual_ConversionQuantity,

      
     B.companycode          as plan_CompanyCode,
     B.fiscalperiod         as plan_FiscalPeriod,
      B.fiscalyear           as plan_FiscalYear,
      B.plant                as plan_Plant,
      B.totalamount          as plan_Totalamount,
      B.conversion_qty        as plan_Quantity
}
