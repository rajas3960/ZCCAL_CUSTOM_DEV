@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Finance Dashboard View Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZFI_RP_01_V
  as select from ZAPP03_FI_PLAN_ACTUALLS
{

  key Actual_Plant,
  key Actual_CompanyCode,
  key Actual_Fiscal_Period,
  key Actual_fiscal_year,

      sum( Actual_Depreciation)              as Actual_Depreciation,
      sum (Actual_PBT)                       as Actual_PBT,
      sum( Actual_FinanceCharges )           as Actual_FinanceCharges,
      sum(  Actual_Trading )                 as Actual_Trading,
      sum(  Actual_EBITDAPercent )           as Actual_EBITDAPercent,
      sum(   Actual_EBITDA )                 as Actual_EBITDA,
      sum(   Actual_FixedCosts )             as Actual_FixedCosts,
      sum(       Actual_Contribution )       as Actual_Contribution,
      sum(       Actual_ContributionPercent) as Actual_ContributionPercent,
      sum(  Actual_TotalOtherIncome)         as Actual_TotalOtherIncome,
      sum( Actual_NetSales )                 as Actual_NetSales,
      sum(   Actual_TotalVariableCost)       as Actual_TotalVariableCost,
      sum( Actual_Cost_of_Production)        as Actual_Cost_of_Production,
      sum(    Actual_Net_Profit)             as Actual_Net_Profit,
      sum(    Actual_Cost_PROFIT)            as Actual_Cost_PROFIT,
      sum(   Plan_Depreciation)              as Plan_Depreciation,
      sum(   Plan_PBT)                       as Plan_PBT,
      sum(    Plan_FinanceCharges)           as Plan_FinanceCharges,
      sum(    Plan_Trading)                  as Plan_Trading,
      sum(    Plan_EBITDPercent)             as Plan_EBITDPercent,
      sum(    Plan_EBITDA)                   as Plan_EBITDA,
      sum(      Plan_FixedCosts)             as Plan_FixedCosts,
      sum(       Plan_Contribution)          as Plan_Contribution,
      sum(      Plan_ContributionPercent)    as Plan_ContributionPercent,
      sum(     Plan_TotalVariable_Cost)      as Plan_TotalVariable_Cost,
      sum(  Plan_TotalOtherIncome )          as Plan_TotalOtherIncome






}
group by
  Actual_Plant,
  Actual_CompanyCode,
  Actual_Fiscal_Period,
  Actual_fiscal_year
