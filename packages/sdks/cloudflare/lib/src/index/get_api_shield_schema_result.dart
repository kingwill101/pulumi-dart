// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiShieldSchema.
class const GetApiShieldSchemaResult({
  final String? createdAt,

  /// Kind of schema
  /// Available values: "openapiV3".
  final String? kind,

  /// Name of the schema
  final String? name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final bool? omitSource,
  final String? schemaId,

  /// Source of the schema
  final String? source,

  /// Flag whether schema is enabled for validation.
  final bool? validationEnabled,

  /// Identifier.
  final String? zoneId,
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
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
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
