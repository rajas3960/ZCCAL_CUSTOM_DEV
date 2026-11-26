@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Final Actualls'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

@ObjectModel.supportedCapabilities: [#SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE, #CDS_MODELING_ASSOCIATION_TARGET]
define view entity ZAPP03_FINAL_ACTUALLS
as select from ZAPP03_FINAL_ACTUALLS_B
{
    key CompanyCode,
    key Fiscal_YEAR,
    key Fiscal_Period,
    key Plant,

    CompanyCodeCurrency,

    sum(TOTAL_RAW_MATERIALS) as TOTAL_RAW_MATERIALS,
    sum(TOTAL_FG_WIP) as TOTAL_FG_WIP,
    sum(TOTAL_POWER) as TOTAL_POWER,
    sum(TOTAL_FUEL) as TOTAL_FUEL,
    sum(TOTAL_LABOUR) as TOTAL_LABOUR,

    sum(TOTAL_Depreciation) as Depreciation,

    sum(TOTAL_OTHER_INCOME) * -1 as TotalOtherIncome,

    sum(TOTAL_VARIABLE_COST) as TotalVariableCost,

    sum(TOTAL_CONTRIBUTION) as Contribution,
    sum(ContributionMarginPercent) as ContributionMarginPercent,
    sum(TOTAL_Employees_R_B) as TOTAL_Employees_R_B,
    sum(TOTAL_R_M_Machinery) as TOTAL_R_M_Machinery,
    sum(TOTAL_Insurance) as TOTAL_Insurance,
    sum(TOTAL_Trvelling_Expenses) as TOTAL_Trvelling_Expenses,
    sum(TOTAL_Miscellaneous_Expe) as TOTAL_Miscellaneous_Expe,
    sum(TOTAL_Director_Rem) as TOTAL_Director_Rem,
    sum(TOTAL_Auditors_Rem) as TOTAL_Auditors_Rem,

    sum(TOTAL_Finance_Charges) as FinanceCharges,

    sum(TOTAL_Frt_ED_paid) as TOTAL_Frt_ED_paid,

    sum(TOTAL_Trading_Profit) * -1 as Trading,

    sum(Total_Fixed_Cost) as FixedCosts,

    sum(EBITDA) as EBITDA,
    sum(EBITDA_MARGIN_PERCENT) as EBITDAPERCENT,
    sum(Total_Net_Sales) * -1 as NetSales,

    sum(TOTAL_COST_OF_PRODUCTION) as TOTAL_COST_OF_PRODUCTION,

    sum(NET_PROFIT) as NET_PROFIT,

    sum(NET_PROFIT) + sum(TOTAL_Depreciation)
        as TOTAL_COST_PROFIT,

    sum(NET_PROFIT) + sum(TOTAL_Trading_Profit)
        as PBT

}
group by
    CompanyCode,
    Fiscal_YEAR,
    Fiscal_Period,
    Plant,
    CompanyCodeCurrency



//define view entity ZAPP03_FINAL_ACTUALLS as select from ZAPP03_CASHPROFIT
//
//{
//    key CompanyCode,
//    key Fiscal_YEAR,
//    key Fiscal_Period,
//    key Plant,
//     CompanyCodeCurrency,
//    TOTAL_RAW_MATERIALS,
//    TOTAL_FG_WIP,
//    TOTAL_POWER,
//    TOTAL_FUEL,
//    TOTAL_LABOUR,
//    TOTAL_Depreciation                    as Depreciation ,
//    TOTAL_OTHER_INCOME * -1                    as TotalOtherIncome, 
//    TOTAL_VARIABLE_COST                   as TotalVariableCost,
//    TOTAL_CONTRIBUTION                    as Contribution, 
//    TOTAL_Employees_R_B, 
//    TOTAL_R_M_Machinery,
//    TOTAL_Insurance,
//    TOTAL_Trvelling_Expenses,
//    TOTAL_Miscellaneous_Expe,
//    TOTAL_Director_Rem,
//    TOTAL_Auditors_Rem,
//    TOTAL_Finance_Charges                 as FinanceCharges,
//    TOTAL_Frt_ED_paid,
//    TOTAL_Trading_Profit * -1                 as Trading,
//    Total_Fixed_Cost                      as FixedCosts,
//    EBITDA,
//    Total_Net_Sales * -1                      as NetSales,
////    CONTRIBUTION_MARGIN_PERCENT           as ContributionMarginPercent,
//    cast( CONTRIBUTION_MARGIN_PERCENT as abap.dec(15,2) ) as ContributionMarginPercent,
//    EBITDA_MARGIN_PERCENT                 as EBITDAPercent,
//    TOTAL_COST_OF_PRODUCTION,
//    NET_PROFIT,
//    
//      NET_PROFIT
//    + TOTAL_Depreciation
//    as TOTAL_COST_PROFIT,
//    
//    NET_PROFIT
//    +TOTAL_Trading_Profit
//    as  PBT
//    
//    
//    
//}
