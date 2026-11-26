@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TEST'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZDB_TEST as select from ZDB_DASBOARD_RV as H

left outer join ZSD_RP_01_V as SD on SD.Actual_CompanyCode = H.Bukrs
and SD.Actual_FiscalPeriod = H.Montha
and SD.Actual_FiscalYear = H.Yeard
//and SD.Actual_Plant = H.Werks

left outer join ZPP_RP_01_V as PP on PP.actual_CompanyCode = H.Bukrs
and PP.actual_Fiscal_Period = H.Montha
and PP.actual_FiscalYear = H.Yeard
and PP.actual_Plant = H.Werks

left outer join ZFI_RP_01_V as FI on FI.Actual_CompanyCode = H.Bukrs
and FI.Actual_Fiscal_Period = H.Montha
and FI.Actual_fiscal_year = H.Yeard
//and FI.Actual_Plant = H.Werks 
//and ( FI.Actual_Plant = H.Werks
//      or FI.Actual_Plant = '' )

left outer join ZDASH_PLAN_RV as PLAN on PLAN.companycode = H.Bukrs
and PLAN.fiscalperiod = H.Montha
and PLAN.fiscalyear = H.Yeard
//and PLAN.plant = H.Werks

{


key H.Bukrs,
//key H.Werks,    
key H.Montha,
key H.Yeard,

//FI.Actual_Plant as FI_Plant,
//PP.actual_Plant as PP_Plant,
//SD.Actual_Plant as SD_Plant,
//H.Werks,
FI.Actual_Depreciation,
FI.Actual_PBT,
FI.Actual_FinanceCharges,
FI.Actual_Trading,
FI.Actual_EBITDAPercent,
FI.Actual_EBITDA,
FI.Actual_FixedCosts,
FI.Actual_Contribution,
//FI.Actual_ContributionPercent,
cast( FI.Actual_ContributionPercent as abap.dec(15,2) ) as Actual_ContributionPercent,
FI.Actual_TotalOtherIncome,
FI.Actual_TotalVariableCost,
FI.Actual_Cost_of_Production,
FI.Actual_Net_Profit,
FI.Actual_Cost_PROFIT,
PLAN.depreciation  as Plan_Depreciation,
PLAN.pbt as Plan_PBT,
PLAN.financecharges as Plan_FinanceCharges,
PLAN.trading as Plan_Trading,
PLAN.ebitdapercent as Plan_EBITDPercent,
PLAN.ebitda as Plan_EBITDA,
PLAN.fixedcosts as Plan_FixedCosts,
PLAN.contribution as Plan_Contribution,
PLAN.contributionpercent as Plan_ContributionPercent,
PLAN.totalvariablecost as Plan_TotalVariable_Cost,
PLAN.totalotherincome as Plan_TotalOtherIncome, 
@Semantics.amount.currencyCode: 'actual_CompanyCodeCurrency'
PP.actual_TotalAmount as ProductionActualValue ,
PP.actual_MaterialBaseUnit,
@Semantics.quantity.unitOfMeasure: 'actual_MaterialBaseUnit'
PP.actual_Quantity as ProductionActualQuantity ,
PP.actual_CompanyCodeCurrency,
PLAN.productionquantity as ProductionPlannedQuantity ,
PLAN.productiontotalamount as ProductionPlannedValue ,
SD.Actual_ConversionQuantity as SalesPMT ,
SD.Actual_ConversionQuantity as SalesQuantity ,
SD.Actual_TransactionCurrency,
@Semantics.amount.currencyCode: 'Actual_TransactionCurrency'
SD.actual_NetAmount  as SalesActualValue ,
SD.SalesECU,
PLAN.salestotalamount as SalesPlannedValue ,
PLAN.salesquantity as SalesPlannedQuantity 
 

    
}
