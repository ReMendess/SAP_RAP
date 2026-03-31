@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Airport Entity'

@Metadata.ignorePropagatedAnnotations: true

define view entity Z_AIRPORT_RMDEOLIVEIR
  as select from /dmo/airport

{
  key airport_id as AirportId,

      @Semantics.text: true
      name       as Name,

      city       as City,
      country    as Country
}
