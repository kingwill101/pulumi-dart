// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSchemaValidationSchemasListResult({
  required final pulumi.Input<String> createdAt,

  /// A unique identifier of this schema
  required final pulumi.Input<String> id,

  /// The kind of the schema
  /// Available values: "openapiV3".
  required final pulumi.Input<String> kind,

  /// A human-readable name for the schema
  required final pulumi.Input<String> name,

  /// A unique identifier of this schema
  required final pulumi.Input<String> schemaId,

  /// The raw schema, e.g., the OpenAPI schema, either as JSON or YAML
  required final pulumi.Input<String> source,

  /// An indicator if this schema is enabled
  required final pulumi.Input<bool> validationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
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
