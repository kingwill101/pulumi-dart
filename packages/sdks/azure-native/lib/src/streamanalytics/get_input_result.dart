import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_input_properties_response.dart';
import 'stream_input_properties_response.dart';

/// Result data returned by getInput.
class const GetInputResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// The properties that are associated with an input. Required on PUT (CreateOrReplace) requests.
  final dynamic properties,

  /// Resource type
  final String? type,
}) {
  /// Typed view of [properties].
  GetInputResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetInputResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetInputResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetInputResultPropertiesUnion item => item,
    ReferenceInputPropertiesResponse item =>
      GetInputResultPropertiesUnionAsReferenceInputPropertiesResponse(item),
    StreamInputPropertiesResponse item =>
      GetInputResultPropertiesUnionAsStreamInputPropertiesResponse(item),
    Map map => pulumi.decodeObject(map, GetInputResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetInputResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Reference' =>
      GetInputResultPropertiesUnionAsReferenceInputPropertiesResponse(
        ReferenceInputPropertiesResponse.fromMap(map),
      ),
    'Stream' => GetInputResultPropertiesUnionAsStreamInputPropertiesResponse(
      StreamInputPropertiesResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetInputResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetInputResultPropertiesUnionAsReferenceInputPropertiesResponse(
  final ReferenceInputPropertiesResponse value,
) extends GetInputResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Reference', ...value.toMap()};
}

final class const GetInputResultPropertiesUnionAsStreamInputPropertiesResponse(
  final StreamInputPropertiesResponse value,
) extends GetInputResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Stream', ...value.toMap()};
}
