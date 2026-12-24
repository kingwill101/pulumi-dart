import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_mqtt_destination.dart';
import 'event_storage_destination.dart';
import 'namespace_discovered_event_data_point.dart';

/// Defines the event properties.
class const NamespaceDiscoveredEvent({
  /// Array of data points that are part of the event. Each data point can have a per-data point configuration.
  final pulumi.Input<List<NamespaceDiscoveredEventDataPoint>?>? dataPoints,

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
  pulumi.Output<List<NamespaceDiscoveredEventDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredEventDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceDiscoveredEventDestinationsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<NamespaceDiscoveredEventDestinationsUnion>(
                    items,
                    NamespaceDiscoveredEventDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredEventDataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredEventDataPoint,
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
          NamespaceDiscoveredEventDataPoint.fromMap,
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
sealed class NamespaceDiscoveredEventDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredEventDestinationsUnion item => item,
    EventMqttDestination item =>
      NamespaceDiscoveredEventDestinationsUnionAsEventMqttDestination(item),
    EventStorageDestination item =>
      NamespaceDiscoveredEventDestinationsUnionAsEventStorageDestination(item),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredEventDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredEventDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' => NamespaceDiscoveredEventDestinationsUnionAsEventMqttDestination(
      EventMqttDestination.fromMap(map),
    ),
    'Storage' =>
      NamespaceDiscoveredEventDestinationsUnionAsEventStorageDestination(
        EventStorageDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredEventDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredEventDestinationsUnionAsEventMqttDestination(
  final EventMqttDestination value,
) extends NamespaceDiscoveredEventDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredEventDestinationsUnionAsEventStorageDestination(
  final EventStorageDestination value,
) extends NamespaceDiscoveredEventDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
