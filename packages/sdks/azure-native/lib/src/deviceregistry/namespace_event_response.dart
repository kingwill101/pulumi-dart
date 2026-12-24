import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_mqtt_destination_response.dart';
import 'event_storage_destination_response.dart';
import 'namespace_event_data_point_response.dart';

/// Defines the event properties.
class const NamespaceEventResponse({
  /// Array of data points that are part of the event. Each data point can have a per-data point configuration.
  final pulumi.Input<List<NamespaceEventDataPointResponse>?>? dataPoints,

  /// Destinations for an event.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? eventConfiguration,

  /// The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  required final pulumi.Input<String> eventNotifier,

  /// The name of the event.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceEventResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceEventResponseDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceEventResponseDestinationsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<NamespaceEventResponseDestinationsUnion>(
                    items,
                    NamespaceEventResponseDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceEventDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceEventDataPointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations': ?destinations,
      'eventConfiguration': ?eventConfiguration,
      'eventNotifier': eventNotifier,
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
          NamespaceEventDataPointResponse.fromMap,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceEventResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceEventResponseDestinationsUnion item => item,
    EventMqttDestinationResponse item =>
      NamespaceEventResponseDestinationsUnionAsEventMqttDestinationResponse(
        item,
      ),
    EventStorageDestinationResponse item =>
      NamespaceEventResponseDestinationsUnionAsEventStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceEventResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceEventResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      NamespaceEventResponseDestinationsUnionAsEventMqttDestinationResponse(
        EventMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceEventResponseDestinationsUnionAsEventStorageDestinationResponse(
        EventStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceEventResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceEventResponseDestinationsUnionAsEventMqttDestinationResponse(
  final EventMqttDestinationResponse value,
) extends NamespaceEventResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceEventResponseDestinationsUnionAsEventStorageDestinationResponse(
  final EventStorageDestinationResponse value,
) extends NamespaceEventResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
