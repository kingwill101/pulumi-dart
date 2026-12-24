import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_mqtt_destination.dart';
import 'stream_storage_destination.dart';

/// Defines the stream properties.
class const NamespaceStream({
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
  pulumi.Output<List<NamespaceStreamDestinationsUnion>?>?
  get destinationsValue =>
      destinations?.toOutput().apply<List<NamespaceStreamDestinationsUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<NamespaceStreamDestinationsUnion>>(
              value,
              (items) => pulumi.decodeList<NamespaceStreamDestinationsUnion>(
                items,
                NamespaceStreamDestinationsUnion.fromValue,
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
sealed class NamespaceStreamDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceStreamDestinationsUnion item => item,
    StreamMqttDestination item =>
      NamespaceStreamDestinationsUnionAsStreamMqttDestination(item),
    StreamStorageDestination item =>
      NamespaceStreamDestinationsUnionAsStreamStorageDestination(item),
    Map map => pulumi.decodeObject(
      map,
      NamespaceStreamDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceStreamDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' => NamespaceStreamDestinationsUnionAsStreamMqttDestination(
      StreamMqttDestination.fromMap(map),
    ),
    'Storage' => NamespaceStreamDestinationsUnionAsStreamStorageDestination(
      StreamStorageDestination.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown NamespaceStreamDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceStreamDestinationsUnionAsStreamMqttDestination(
  final StreamMqttDestination value,
) extends NamespaceStreamDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceStreamDestinationsUnionAsStreamStorageDestination(
  final StreamStorageDestination value,
) extends NamespaceStreamDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
