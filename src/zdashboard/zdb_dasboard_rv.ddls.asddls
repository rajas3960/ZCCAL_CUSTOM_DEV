@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Dashboard Root View Entity'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZDB_DASBOARD_RV
  as select from zci_matrix_t1
{
//  key uuid          as Uuid,
   key   bukrs         as Bukrs,
   key   werks         as Werks,
   key   montha        as Montha, 
   key    yeard        as Yeard,
      @Semantics.user.createdBy: true
      createdby     as Createdby,
      @Semantics.systemDateTime.createdAt: true
      createdat     as Createdat,
      @Semantics.user.lastChangedBy: true
      lastchangedby as Lastchangedby,
      @Semantics.systemDateTime.lastChangedAt: true
      lastchangedat as Lastchangedat
}
