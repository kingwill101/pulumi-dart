// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SchemaValidationSchemas resources.
class const SchemaValidationSchemasState({
  final pulumi.Input<String?>? createdAt,

  /// The kind of the schema
  /// Available values: "openapiV3".
  final pulumi.Input<String?>? kind,

  /// A human-readable name for the schema
  final pulumi.Input<String?>? name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,

  /// A unique identifier of this schema
  final pulumi.Input<String?>? schemaId,

  /// The raw schema, e.g., the OpenAPI schema, either as JSON or YAML
  final pulumi.Input<String?>? source,

  /// An indicator if this schema is enabled
  final pulumi.Input<bool?>? validationEnabled,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'kind': ?kind,
      'name': ?name,
      'omitSource': ?omitSource,
      'schemaId': ?schemaId,
      'source': ?source,
      'validationEnabled': ?validationEnabled,
      'zoneId': ?zoneId,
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
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
