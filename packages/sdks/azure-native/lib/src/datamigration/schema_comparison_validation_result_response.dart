// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_comparison_validation_result_type_response.dart';
import 'validation_error_response.dart';

/// Results for schema comparison between the source and target
class const SchemaComparisonValidationResultResponse({
  /// List of schema differences between the source and target databases
  final pulumi.Input<SchemaComparisonValidationResultTypeResponse?>?
  schemaDifferences,

  /// Count of source database objects
  final pulumi.Input<Map<String, double>?>? sourceDatabaseObjectCount,

  /// Count of target database objects
  final pulumi.Input<Map<String, double>?>? targetDatabaseObjectCount,

  /// List of errors that happened while performing schema compare validation
  final pulumi.Input<ValidationErrorResponse?>? validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaDifferences':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaComparisonValidationResultTypeResponse,
            Map<String, dynamic>
          >(schemaDifferences, (value) => value.toMap()),
      'sourceDatabaseObjectCount': ?sourceDatabaseObjectCount,
      'targetDatabaseObjectCount': ?targetDatabaseObjectCount,
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationErrorResponse,
            Map<String, dynamic>
          >(validationErrors, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaDifferences: pulumi.decodeOptionalObjectInput(
        map['schemaDifferences'],
        SchemaComparisonValidationResultTypeResponse.fromMap,
      ),
      sourceDatabaseObjectCount: pulumi.decodeOptionalInput(
        map['sourceDatabaseObjectCount'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      targetDatabaseObjectCount: pulumi.decodeOptionalInput(
        map['targetDatabaseObjectCount'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      validationErrors: pulumi.decodeOptionalObjectInput(
        map['validationErrors'],
        ValidationErrorResponse.fromMap,
      ),
    );
  }
}
