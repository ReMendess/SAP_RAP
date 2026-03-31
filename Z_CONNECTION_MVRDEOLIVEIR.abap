@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Connection Entity'

@Metadata.ignorePropagatedAnnotations: true

@Search.searchable: true

define view entity Z_CONNECTION_MVRDEOLIVEIR
  as select from /dmo/connection

  association [1..*] to Z_FLIGHT_RMDEOLIVEIR     as _Flights     on $projection.CarrierId = _Flights.CarrierId and $projection.ConnectionId = _Flights.ConnectionId
  association [1..1] to Z_CARRIER_GM_RMDEOLIVEIR as _Carrier     on $projection.CarrierId = _Carrier.CarrierID
  association [1] to    Z_AIRPORT_RMDEOLIVEIR    as _Airport     on $projection.AirportFromId = _Airport.AirportId
  association [1] to    Z_AIRPORT_RMDEOLIVEIR    as _AirportDest on $projection.AirportToId = _AirportDest.AirportId

{
      @Consumption.valueHelpDefinition: [ { entity: { name: 'Z_CARRIER_GM_RMDEOLIVEIR', element: 'Name' } } ]
      @ObjectModel.text.association: '_Carrier'
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      
      
      @UI.facet: [ { id: 'Connection',
                     purpose: #STANDARD,
                     position: 10,
                     label: 'Conexões',
                     type: #IDENTIFICATION_REFERENCE },
                   { id: 'Flights',
                     purpose: #STANDARD,
                     position: 20,
                     label: 'Voos',
                     type: #LINEITEM_REFERENCE,
                     targetElement: '_Flights' } ]
                     
                     
      @UI.identification: [ { position: 10 } ]
      @UI.lineItem: [ { position: 10, label: 'Companhia' } ]
      @UI.selectionField: [ { position: 10 } ]
  key carrier_id      as CarrierId,


      @UI.identification: [ { position: 20 } ]
      @UI.lineItem: [ { position: 20, label: 'Conexão' } ]
  key connection_id   as ConnectionId,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'Z_AIRPORT_RMDEOLIVEIR', element: 'AirportId' } } ]
      @ObjectModel.text.association: '_Airport'
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      @UI.identification: [ { position: 30 } ]
      @UI.lineItem: [ { position: 30, label: 'Aeroporto Origem' } ]
      @UI.selectionField: [ { position: 30 } ]
      airport_from_id as AirportFromId,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'Z_AIRPORT_RMDEOLIVEIR', element: 'AirportId' } } ]
      @ObjectModel.text.association: '_AirportDest'
      @UI.identification: [ { position: 40 } ]
      @UI.lineItem: [ { position: 40, label: 'Aeroporto Destino' } ]
      @UI.selectionField: [ { position: 40 } ]
      airport_to_id   as AirportToId,

      @UI.identification: [ { position: 50 } ]
      @UI.lineItem: [ { position: 50 } ]
      departure_time  as DepartureTime,

      @UI.identification: [ { position: 60 } ]
      @UI.lineItem: [ { position: 36 } ]
      arrival_time    as ArrivalTime,

      @UI.identification: [ { position: 70 } ]
      @UI.lineItem: [ { position: 70, label: 'Distancia', criticality: 'DistanceCriticality' } ]
      distance        as Distance,

      @UI.identification: [ { position: 80 } ]
      @UI.lineItem: [ { position: 80 } ]
      distance_unit   as DistanceUnit,

      @UI.hidden: true
      case
        when distance < 500  then 3  // Positive (verde)
        when distance < 2000 then 2  // Critical (amarelo/laranja)
        else                      1  // Negative (vermelho)
      end as DistanceCriticality,

      // Associação
      _Flights,
      _Carrier,
      _Airport,
      _AirportDest
}
