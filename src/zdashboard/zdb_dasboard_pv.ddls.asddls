@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Dashboard Projection View Entity'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZDB_DASBOARD_PV provider contract transactional_query as projection on ZDB_DASBOARD_RV
{

 key   Bukrs         as Bukrs,
   key   Werks         as Werks,
   key   Montha        as Montha, 
   key    Yeard        as Yeard,
      @Semantics.user.createdBy: true
      Createdby     as Createdby,
      @Semantics.systemDateTime.createdAt: true
      Createdat     as Createdat,
      @Semantics.user.lastChangedBy: true
      Lastchangedby as Lastchangedby,
      @Semantics.systemDateTime.lastChangedAt: true
      Lastchangedat as Lastchangedat

//    key Uuid,
//    Bukrs, 
//    Werks,
//    Montha,
//    Yeard,
//   @Semantics.user.createdBy: true    
//    Createdby,
//    @Semantics.systemDateTime.createdAt: true    
//    Createdat,
//    @Semantics.user.lastChangedBy: true    
//    Lastchangedby,
//    @Semantics.systemDateTime.lastChangedAt: true    
//    Lastchangedat
}
