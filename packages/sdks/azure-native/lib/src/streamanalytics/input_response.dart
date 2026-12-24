import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_input_properties_response.dart';
import 'stream_input_properties_response.dart';

/// An input object, containing all information associated with the named input. All inputs are contained under a streaming job.
class const InputResponse({
  /// Resource Id
  required final pulumi.Input<String> id,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with an input. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? properties,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [properties].
  pulumi.Output<InputResponsePropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<InputResponsePropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : InputResponsePropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': ?name,
      'properties': ?properties,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class InputResponsePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    InputResponsePropertiesUnion item => item,
    ReferenceInputPropertiesResponse item =>
      InputResponsePropertiesUnionAsReferenceInputPropertiesResponse(item),
    StreamInputPropertiesResponse item =>
      InputResponsePropertiesUnionAsStreamInputPropertiesResponse(item),
    Map map => pulumi.decodeObject(map, InputResponsePropertiesUnion.fromMap),
    _ => throw FormatException('Invalid InputResponsePropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Reference' =>
      InputResponsePropertiesUnionAsReferenceInputPropertiesResponse(
        ReferenceInputPropertiesResponse.fromMap(map),
      ),
    'Stream' => InputResponsePropertiesUnionAsStreamInputPropertiesResponse(
      StreamInputPropertiesResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown InputResponsePropertiesUnion discriminator',
    ),
  };
}

final class const InputResponsePropertiesUnionAsReferenceInputPropertiesResponse(
  final ReferenceInputPropertiesResponse value,
) extends InputResponsePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Reference', ...value.toMap()};
}

final class const InputResponsePropertiesUnionAsStreamInputPropertiesResponse(
  final StreamInputPropertiesResponse value,
) extends InputResponsePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Stream', ...value.toMap()};
}
