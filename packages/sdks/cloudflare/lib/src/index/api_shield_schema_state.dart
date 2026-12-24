// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_schema_schema.dart';
import 'api_shield_schema_upload_details.dart';

/// Input properties used for looking up and filtering ApiShieldSchema resources.
class const ApiShieldSchemaState({
  final pulumi.Input<String?>? createdAt,

  /// Schema file bytes
  final pulumi.Input<String?>? file,

  /// Kind of schema
  /// Available values: "openapiV3".
  final pulumi.Input<String?>? kind,

  /// Name of the schema
  final pulumi.Input<String?>? name,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,
  final pulumi.Input<ApiShieldSchemaSchema?>? schema,
  final pulumi.Input<String?>? schemaId,

  /// Source of the schema
  final pulumi.Input<String?>? source,
  final pulumi.Input<ApiShieldSchemaUploadDetails?>? uploadDetails,

  /// Flag whether schema is enabled for validation.
  /// Available values: "true", "false".
  final pulumi.Input<String?>? validationEnabled,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'file': ?file,
      'kind': ?kind,
      'name': ?name,
      'omitSource': ?omitSource,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldSchemaSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'schemaId': ?schemaId,
      'source': ?source,
      'uploadDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldSchemaUploadDetails,
            Map<String, dynamic>
          >(uploadDetails, (value) => value.toMap()),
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
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        ApiShieldSchemaSchema.fromMap,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      uploadDetails: pulumi.decodeOptionalObjectInput(
        map['uploadDetails'],
        ApiShieldSchemaUploadDetails.fromMap,
      ),
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
