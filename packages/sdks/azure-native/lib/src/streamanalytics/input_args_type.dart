import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_input_properties.dart';
import 'stream_input_properties.dart';

/// The set of arguments for Input.
class const InputArgsType({
  /// The name of the input.
  final pulumi.Input<String?>? inputName,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with an input. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<InputArgsTypePropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<InputArgsTypePropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : InputArgsTypePropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputName': ?inputName,
      'jobName': jobName,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputName: pulumi.decodeOptionalInput(
        map['inputName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class InputArgsTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    InputArgsTypePropertiesUnion item => item,
    ReferenceInputProperties item =>
      InputArgsTypePropertiesUnionAsReferenceInputProperties(item),
    StreamInputProperties item =>
      InputArgsTypePropertiesUnionAsStreamInputProperties(item),
    Map map => pulumi.decodeObject(map, InputArgsTypePropertiesUnion.fromMap),
    _ => throw FormatException('Invalid InputArgsTypePropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Reference' => InputArgsTypePropertiesUnionAsReferenceInputProperties(
      ReferenceInputProperties.fromMap(map),
    ),
    'Stream' => InputArgsTypePropertiesUnionAsStreamInputProperties(
      StreamInputProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown InputArgsTypePropertiesUnion discriminator',
    ),
  };
}

final class const InputArgsTypePropertiesUnionAsReferenceInputProperties(
  final ReferenceInputProperties value,
) extends InputArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Reference', ...value.toMap()};
}

final class const InputArgsTypePropertiesUnionAsStreamInputProperties(
  final StreamInputProperties value,
) extends InputArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Stream', ...value.toMap()};
}
