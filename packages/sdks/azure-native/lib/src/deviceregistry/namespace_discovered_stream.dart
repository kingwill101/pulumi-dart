import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_mqtt_destination.dart';
import 'stream_storage_destination.dart';

/// Defines the stream properties.
class const NamespaceDiscoveredStream({
  /// Destinations for a stream.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Timestamp (in UTC) indicating when the stream was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// Name of the stream definition.
  required final pulumi.Input<String> name,

  /// Stringified JSON that contains connector-specific configuration for the specific stream.
  final pulumi.Input<String?>? streamConfiguration,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceDiscoveredStreamDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredStreamDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceDiscoveredStreamDestinationsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<NamespaceDiscoveredStreamDestinationsUnion>(
                    items,
                    NamespaceDiscoveredStreamDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'streamConfiguration': ?streamConfiguration,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      streamConfiguration: pulumi.decodeOptionalInput(
        map['streamConfiguration'],
        pulumi.decodeString,
      ),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceDiscoveredStreamDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredStreamDestinationsUnion item => item,
    StreamMqttDestination item =>
      NamespaceDiscoveredStreamDestinationsUnionAsStreamMqttDestination(item),
    StreamStorageDestination item =>
      NamespaceDiscoveredStreamDestinationsUnionAsStreamStorageDestination(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredStreamDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredStreamDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' => NamespaceDiscoveredStreamDestinationsUnionAsStreamMqttDestination(
      StreamMqttDestination.fromMap(map),
    ),
    'Storage' =>
      NamespaceDiscoveredStreamDestinationsUnionAsStreamStorageDestination(
        StreamStorageDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredStreamDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredStreamDestinationsUnionAsStreamMqttDestination(
  final StreamMqttDestination value,
) extends NamespaceDiscoveredStreamDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredStreamDestinationsUnionAsStreamStorageDestination(
  final StreamStorageDestination value,
) extends NamespaceDiscoveredStreamDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
