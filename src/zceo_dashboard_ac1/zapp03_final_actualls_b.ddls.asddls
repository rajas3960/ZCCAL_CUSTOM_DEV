@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PLAN B'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAPP03_FINAL_ACTUALLS_B as select from ZAPP03_CASHPROFIT
{
    key CompanyCode,
    key Fiscal_YEAR,
    key Fiscal_Period,

    key case
        when CompanyCode = '1000' and Plant = '' then '1100'
        when CompanyCode = '2000' and Plant = '' then '2100'
        when CompanyCode = '3000' and Plant = '' then '3100'
        else Plant
    end as Plant,

    CompanyCodeCurrency,

    TOTAL_RAW_MATERIALS,
    TOTAL_FG_WIP,
    TOTAL_POWER,
    TOTAL_FUEL,
    TOTAL_LABOUR,
    TOTAL_Depreciation,
    TOTAL_OTHER_INCOME,
    TOTAL_VARIABLE_COST,
    TOTAL_CONTRIBUTION,
    TOTAL_Employees_R_B,
    TOTAL_R_M_Machinery,
    TOTAL_Insurance,
    TOTAL_Trvelling_Expenses,
    TOTAL_Miscellaneous_Expe,
    TOTAL_Director_Rem,
    TOTAL_Auditors_Rem,
    TOTAL_Finance_Charges,
    TOTAL_Frt_ED_paid,
    TOTAL_Trading_Profit,
    Total_Fixed_Cost,
    EBITDA,
    Total_Net_Sales,
//    CONTRIBUTION_MARGIN_PERCENT,
cast( CONTRIBUTION_MARGIN_PERCENT as abap.dec(15,2) ) as ContributionMarginPercent,
    EBITDA_MARGIN_PERCENT,
    TOTAL_COST_OF_PRODUCTION,
    NET_PROFIT
}
