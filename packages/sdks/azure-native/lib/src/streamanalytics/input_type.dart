import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_input_properties.dart';
import 'stream_input_properties.dart';

/// An input object, containing all information associated with the named input. All inputs are contained under a streaming job.
class const InputType({
  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with an input. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? properties,
}) {
  /// Typed view of [properties].
  pulumi.Output<InputTypePropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<InputTypePropertiesUnion?>(
          input,
          (value) =>
              value == null ? null : InputTypePropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'properties': ?properties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class InputTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    InputTypePropertiesUnion item => item,
    ReferenceInputProperties item =>
      InputTypePropertiesUnionAsReferenceInputProperties(item),
    StreamInputProperties item =>
      InputTypePropertiesUnionAsStreamInputProperties(item),
    Map map => pulumi.decodeObject(map, InputTypePropertiesUnion.fromMap),
    _ => throw FormatException('Invalid InputTypePropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Reference' => InputTypePropertiesUnionAsReferenceInputProperties(
      ReferenceInputProperties.fromMap(map),
    ),
    'Stream' => InputTypePropertiesUnionAsStreamInputProperties(
      StreamInputProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown InputTypePropertiesUnion discriminator',
    ),
  };
}

final class const InputTypePropertiesUnionAsReferenceInputProperties(
  final ReferenceInputProperties value,
) extends InputTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Reference', ...value.toMap()};
}

final class const InputTypePropertiesUnionAsStreamInputProperties(
  final StreamInputProperties value,
) extends InputTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Stream', ...value.toMap()};
}
