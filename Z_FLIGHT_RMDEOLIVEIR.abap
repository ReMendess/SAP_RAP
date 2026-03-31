@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Flight Entity'

@Metadata.ignorePropagatedAnnotations: true

define view entity Z_FLIGHT_RMDEOLIVEIR
  as select from /dmo/flight

  association [1..1] to Z_CARRIER_GM_RMDEOLIVEIR as _Airline on $projection.CarrierId = _Airline.CarrierID

{
      @UI.facet: [ { id: 'Flights',
                     purpose: #STANDARD,
                     position: 10,
                     label: 'Voos',
                     type: #IDENTIFICATION_REFERENCE } ]
      @UI.identification: [ { position: 10 } ]
      @UI.lineItem: [ { position: 10 } ]

  key carrier_id     as CarrierId,

      @UI.identification: [ { position: 20 } ]
      @UI.lineItem: [ { position: 20 } ]

  key connection_id  as ConnectionId,

      @UI.identification: [ { position: 30 } ]
      @UI.lineItem: [ { position: 30 } ]

  key flight_date    as FlightDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      @UI.identification: [ { position: 40 } ]
      @UI.lineItem: [ { position: 40 } ]
      price          as Price,

      @UI.identification: [ { position: 50 } ]
      @UI.lineItem: [ { position: 50 } ]
      currency_code  as CurrencyCode,

      @UI.identification: [ { position: 60 } ]
      @UI.lineItem: [ { position: 60 } ]
      plane_type_id  as PlaneTypeId,

      @UI.identification: [ { position: 70 } ]
      @UI.lineItem: [ { position: 70 } ]
      seats_max      as SeatsMax,

      @UI.identification: [ { position: 80 } ]
      @UI.lineItem: [ { position: 80 } ]
      seats_occupied as SeatsOccupied,

      // Associação
      _Airline
}
