// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_schema_validation_schemas_filter.dart';

/// Result data returned by getSchemaValidationSchemas.
class const GetSchemaValidationSchemasResult({
  final String? createdAt,
  final GetSchemaValidationSchemasFilter? filter,

  /// UUID.
  final String? id,

  /// The kind of the schema
  /// Available values: "openapiV3".
  final String? kind,

  /// A human-readable name for the schema
  final String? name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final bool? omitSource,

  /// UUID.
  final String? schemaId,

  /// The raw schema, e.g., the OpenAPI schema, either as JSON or YAML
  final String? source,

  /// An indicator if this schema is enabled
  final bool? validationEnabled,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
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
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetSchemaValidationSchemasFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      omitSource: pulumi.decodeOptional(map['omitSource'], pulumi.decodeBool),
      schemaId: pulumi.decodeOptional(map['schemaId'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      validationEnabled: pulumi.decodeOptional(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
