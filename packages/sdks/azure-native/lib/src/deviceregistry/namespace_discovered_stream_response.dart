import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_mqtt_destination_response.dart';
import 'stream_storage_destination_response.dart';

/// Defines the stream properties.
class const NamespaceDiscoveredStreamResponse({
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
  pulumi.Output<List<NamespaceDiscoveredStreamResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredStreamResponseDestinationsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<NamespaceDiscoveredStreamResponseDestinationsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    NamespaceDiscoveredStreamResponseDestinationsUnion
                  >(
                    items,
                    NamespaceDiscoveredStreamResponseDestinationsUnion
                        .fromValue,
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
sealed class NamespaceDiscoveredStreamResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredStreamResponseDestinationsUnion item => item,
    StreamMqttDestinationResponse item =>
      NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
        item,
      ),
    StreamStorageDestinationResponse item =>
      NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredStreamResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredStreamResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
        StreamMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
        StreamStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredStreamResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
  final StreamMqttDestinationResponse value,
) extends NamespaceDiscoveredStreamResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
  final StreamStorageDestinationResponse value,
) extends NamespaceDiscoveredStreamResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
