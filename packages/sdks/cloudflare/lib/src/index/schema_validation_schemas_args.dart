// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_schema_validation_schemas_schema_validation_schemas_args_doc}
/// The set of arguments for SchemaValidationSchemas.
/// {@endtemplate}
/// {@macro pulumi_index_schema_validation_schemas_schema_validation_schemas_args_doc}
class const SchemaValidationSchemasArgs({
  /// The kind of the schema
  /// Available values: "openapiV3".
  required final pulumi.Input<String> kind,

  /// A human-readable name for the schema
  required final pulumi.Input<String> name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,

  /// The raw schema, e.g., the OpenAPI schema, either as JSON or YAML
  required final pulumi.Input<String> source,

  /// An indicator if this schema is enabled
  required final pulumi.Input<bool> validationEnabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'name': name,
      'omitSource': ?omitSource,
      'source': source,
      'validationEnabled': validationEnabled,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      validationEnabled: pulumi.decodeInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
