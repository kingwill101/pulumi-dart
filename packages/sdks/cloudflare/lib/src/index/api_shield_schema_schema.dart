// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiShieldSchemaSchema({
  final pulumi.Input<String?>? createdAt,

  /// Kind of schema
  /// Available values: "openapiV3".
  final pulumi.Input<String?>? kind,

  /// Name of the schema
  final pulumi.Input<String?>? name,

  /// UUID.
  final pulumi.Input<String?>? schemaId,

  /// Source of the schema
  final pulumi.Input<String?>? source,

  /// Flag whether schema is enabled for validation.
  final pulumi.Input<bool?>? validationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'kind': ?kind,
      'name': ?name,
      'schemaId': ?schemaId,
      'source': ?source,
      'validationEnabled': ?validationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
