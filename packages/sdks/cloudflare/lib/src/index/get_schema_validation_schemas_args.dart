// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_schema_validation_schemas_filter.dart';

/// {@template pulumi_index_get_schema_validation_schemas_get_schema_validation_schemas_args_doc}
/// Arguments for getSchemaValidationSchemas.
/// {@endtemplate}
/// {@macro pulumi_index_get_schema_validation_schemas_get_schema_validation_schemas_args_doc}
class const GetSchemaValidationSchemasArgs({
  final pulumi.Input<GetSchemaValidationSchemasFilter?>? filter,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,

  /// UUID.
  final pulumi.Input<String?>? schemaId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetSchemaValidationSchemasFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'omitSource': ?omitSource,
      'schemaId': ?schemaId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetSchemaValidationSchemasFilter.fromMap,
      ),
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
