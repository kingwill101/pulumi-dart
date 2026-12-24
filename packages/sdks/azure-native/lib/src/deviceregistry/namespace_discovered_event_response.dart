import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_mqtt_destination_response.dart';
import 'event_storage_destination_response.dart';
import 'namespace_discovered_event_data_point_response.dart';

/// Defines the event properties.
class const NamespaceDiscoveredEventResponse({
  /// Array of data points that are part of the event. Each data point can have a per-data point configuration.
  final pulumi.Input<List<NamespaceDiscoveredEventDataPointResponse>?>?
  dataPoints,

  /// Destinations for an event.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? eventConfiguration,

  /// The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  required final pulumi.Input<String> eventNotifier,

  /// UTC timestamp indicating when the event was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// The name of the event.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceDiscoveredEventResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredEventResponseDestinationsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<NamespaceDiscoveredEventResponseDestinationsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    NamespaceDiscoveredEventResponseDestinationsUnion
                  >(
                    items,
                    NamespaceDiscoveredEventResponseDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredEventDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredEventDataPointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations': ?destinations,
      'eventConfiguration': ?eventConfiguration,
      'eventNotifier': eventNotifier,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredEventDataPointResponse.fromMap,
        ),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      eventConfiguration: pulumi.decodeOptionalInput(
        map['eventConfiguration'],
        pulumi.decodeString,
      ),
      eventNotifier: pulumi.decodeInput(
        map['eventNotifier'],
        pulumi.decodeString,
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceDiscoveredEventResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredEventResponseDestinationsUnion item => item,
    EventMqttDestinationResponse item =>
      NamespaceDiscoveredEventResponseDestinationsUnionAsEventMqttDestinationResponse(
        item,
      ),
    EventStorageDestinationResponse item =>
      NamespaceDiscoveredEventResponseDestinationsUnionAsEventStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredEventResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredEventResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      NamespaceDiscoveredEventResponseDestinationsUnionAsEventMqttDestinationResponse(
        EventMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceDiscoveredEventResponseDestinationsUnionAsEventStorageDestinationResponse(
        EventStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredEventResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredEventResponseDestinationsUnionAsEventMqttDestinationResponse(
  final EventMqttDestinationResponse value,
) extends NamespaceDiscoveredEventResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredEventResponseDestinationsUnionAsEventStorageDestinationResponse(
  final EventStorageDestinationResponse value,
) extends NamespaceDiscoveredEventResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
