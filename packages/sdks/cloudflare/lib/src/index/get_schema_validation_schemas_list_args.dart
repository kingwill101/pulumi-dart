// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_schema_validation_schemas_list_get_schema_validation_schemas_list_args_doc}
/// Arguments for getSchemaValidationSchemasList.
/// {@endtemplate}
/// {@macro pulumi_index_get_schema_validation_schemas_list_get_schema_validation_schemas_list_args_doc}
class const GetSchemaValidationSchemasListArgs({
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,

  /// Filter for enabled schemas
  final pulumi.Input<bool?>? validationEnabled,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'omitSource': ?omitSource,
      'validationEnabled': ?validationEnabled,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      validationEnabled: pulumi.decodeOptionalInput(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
