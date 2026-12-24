// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definitions_value_response_metadata.dart';

/// The definition of a parameter that can be provided to the policy.
class const ParameterDefinitionsValueResponse({
  /// The allowed values for the parameter.
  final pulumi.Input<List<dynamic>?>? allowedValues,

  /// The default value for the parameter if no value is provided.
  final pulumi.Input<dynamic>? defaultValue,

  /// General metadata for the parameter.
  final pulumi.Input<ParameterDefinitionsValueResponseMetadata?>? metadata,

  /// Provides validation of parameter inputs during assignment using a self-defined JSON schema. This property is only supported for object-type parameters and follows the Json.NET Schema 2019-09 implementation. You can learn more about using schemas at https://json-schema.org/ and test draft schemas at https://www.jsonschemavalidator.net/.
  final pulumi.Input<dynamic>? schema,

  /// The data type of the parameter.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'defaultValue': ?defaultValue,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            ParameterDefinitionsValueResponseMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'schema': ?schema,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        (value) => value,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ParameterDefinitionsValueResponseMetadata.fromMap,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
