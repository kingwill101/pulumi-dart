import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_mqtt_destination_response.dart';
import 'stream_storage_destination_response.dart';

/// Defines the stream properties.
class const NamespaceStreamResponse({
  /// Destinations for a stream.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Name of the stream definition.
  required final pulumi.Input<String> name,

  /// Stringified JSON that contains connector-specific configuration for the specific stream.
  final pulumi.Input<String?>? streamConfiguration,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceStreamResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceStreamResponseDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceStreamResponseDestinationsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<NamespaceStreamResponseDestinationsUnion>(
                    items,
                    NamespaceStreamResponseDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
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
sealed class NamespaceStreamResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceStreamResponseDestinationsUnion item => item,
    StreamMqttDestinationResponse item =>
      NamespaceStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
        item,
      ),
    StreamStorageDestinationResponse item =>
      NamespaceStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceStreamResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceStreamResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      NamespaceStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
        StreamMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
        StreamStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceStreamResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceStreamResponseDestinationsUnionAsStreamMqttDestinationResponse(
  final StreamMqttDestinationResponse value,
) extends NamespaceStreamResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceStreamResponseDestinationsUnionAsStreamStorageDestinationResponse(
  final StreamStorageDestinationResponse value,
) extends NamespaceStreamResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
