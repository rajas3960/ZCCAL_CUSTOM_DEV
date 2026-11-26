@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PLAN Root View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZDASH_PLAN_RV as select from zdash_plan1
{

//     key uuid, 
  key   plant ,
  key   companycode ,
  key   fiscalyear           ,
  key   fiscalperiod        ,
     depreciation        ,
     pbt                 ,
     financecharges       ,
     trading              ,
    ebitdapercent        ,
    ebitda                ,
    fixedcosts           ,
    contribution          ,
    contributionpercent  ,
    totalotherincome     ,
    totalvariablecost    ,
    productiontotalamount ,
    productionquantity    ,
    salesquantity         ,
    salestotalamount      ,
    @Semantics.user.createdBy: true
    createdby    ,
    @Semantics.systemDateTime.createdAt: true
    createdat    ,
    @Semantics.user.lastChangedBy: true
    lastchangedby ,
    @Semantics.systemDateTime.lastChangedAt: true
    lastchangedat 
    
}
