// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_api_shield_schema_api_shield_schema_args_doc}
/// The set of arguments for ApiShieldSchema.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_schema_api_shield_schema_args_doc}
class const ApiShieldSchemaArgs({
  /// Schema file bytes
  required final pulumi.Input<String> file,

  /// Kind of schema
  /// Available values: "openapiV3".
  required final pulumi.Input<String> kind,

  /// Name of the schema
  final pulumi.Input<String?>? name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,
  final pulumi.Input<String?>? schemaId,

  /// Flag whether schema is enabled for validation.
  /// Available values: "true", "false".
  final pulumi.Input<String?>? validationEnabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file': file,
      'kind': kind,
      'name': ?name,
      'omitSource': ?omitSource,
      'schemaId': ?schemaId,
      'validationEnabled': ?validationEnabled,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
