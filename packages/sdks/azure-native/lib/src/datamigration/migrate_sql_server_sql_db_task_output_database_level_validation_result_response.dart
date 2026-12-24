// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_integrity_validation_result_response.dart';
import 'query_analysis_validation_result_response.dart';
import 'schema_comparison_validation_result_response.dart';

class const MigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse({
  /// Provides data integrity validation result between the source and target tables that are migrated.
  required final pulumi.Input<DataIntegrityValidationResultResponse>
  dataIntegrityValidationResult,

  /// Validation end time
  required final pulumi.Input<String> endedOn,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration Identifier
  required final pulumi.Input<String> migrationId,

  /// Results of some of the query execution result between source and target database
  required final pulumi.Input<QueryAnalysisValidationResultResponse>
  queryAnalysisValidationResult,

  /// Result type
  /// Expected value is 'MigrationDatabaseLevelValidationOutput'.
  required final pulumi.Input<String> resultType,

  /// Provides schema comparison result between source and target database
  required final pulumi.Input<SchemaComparisonValidationResultResponse>
  schemaValidationResult,

  /// Name of the source database
  required final pulumi.Input<String> sourceDatabaseName,

  /// Validation start time
  required final pulumi.Input<String> startedOn,

  /// Current status of validation at the database level
  required final pulumi.Input<String> status,

  /// Name of the target database
  required final pulumi.Input<String> targetDatabaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIntegrityValidationResult':
          pulumi.Input.mapInputValue<
            DataIntegrityValidationResultResponse,
            Map<String, dynamic>
          >(dataIntegrityValidationResult, (value) => value.toMap()),
      'endedOn': endedOn,
      'id': id,
      'migrationId': migrationId,
      'queryAnalysisValidationResult':
          pulumi.Input.mapInputValue<
            QueryAnalysisValidationResultResponse,
            Map<String, dynamic>
          >(queryAnalysisValidationResult, (value) => value.toMap()),
      'resultType': resultType,
      'schemaValidationResult':
          pulumi.Input.mapInputValue<
            SchemaComparisonValidationResultResponse,
            Map<String, dynamic>
          >(schemaValidationResult, (value) => value.toMap()),
      'sourceDatabaseName': sourceDatabaseName,
      'startedOn': startedOn,
      'status': status,
      'targetDatabaseName': targetDatabaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIntegrityValidationResult: pulumi.decodeObjectInput(
        map['dataIntegrityValidationResult'],
        DataIntegrityValidationResultResponse.fromMap,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      migrationId: pulumi.decodeInput(map['migrationId'], pulumi.decodeString),
      queryAnalysisValidationResult: pulumi.decodeObjectInput(
        map['queryAnalysisValidationResult'],
        QueryAnalysisValidationResultResponse.fromMap,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      schemaValidationResult: pulumi.decodeObjectInput(
        map['schemaValidationResult'],
        SchemaComparisonValidationResultResponse.fromMap,
      ),
      sourceDatabaseName: pulumi.decodeInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targetDatabaseName: pulumi.decodeInput(
        map['targetDatabaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
