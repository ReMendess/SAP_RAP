@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Carrier Entity'

@Metadata.ignorePropagatedAnnotations: true

define view entity Z_CARRIER_GM_RMDEOLIVEIR
  as select from /dmo/carrier

{
  key carrier_id as CarrierID,

      @Semantics.text: true
      name       as Name
}
