// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldSchemasResult({
  required final pulumi.Input<String> createdAt,

  /// Kind of schema
  /// Available values: "openapiV3".
  required final pulumi.Input<String> kind,

  /// Name of the schema
  required final pulumi.Input<String> name,

  /// UUID.
  required final pulumi.Input<String> schemaId,

  /// Source of the schema
  required final pulumi.Input<String> source,

  /// Flag whether schema is enabled for validation.
  required final pulumi.Input<bool> validationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'kind': kind,
      'name': name,
      'schemaId': schemaId,
      'source': source,
      'validationEnabled': validationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      validationEnabled: pulumi.decodeInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
