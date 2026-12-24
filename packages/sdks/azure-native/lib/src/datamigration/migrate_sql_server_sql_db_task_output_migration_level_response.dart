// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_summary_result_response.dart';
import 'migration_report_result_response.dart';
import 'migration_validation_result_response.dart';
import 'reportable_exception_response.dart';

class const MigrateSqlServerSqlDbTaskOutputMigrationLevelResponse({
  /// Summary of database results in the migration
  required final pulumi.Input<Map<String, DatabaseSummaryResultResponse>>
  databaseSummary,

  /// Selected databases as a map from database name to database id
  required final pulumi.Input<Map<String, String>> databases,

  /// Duration of task execution in seconds.
  required final pulumi.Input<double> durationInSeconds,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Migration exceptions and warnings.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Migration Report Result, provides unique url for downloading your migration report.
  final pulumi.Input<MigrationReportResultResponse?>? migrationReportResult,

  /// Migration Validation Results
  final pulumi.Input<MigrationValidationResultResponse?>?
  migrationValidationResult,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current status of migration
  required final pulumi.Input<String> status,

  /// Migration status message
  required final pulumi.Input<String> statusMessage,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseSummary':
          pulumi.Input.mapInputValue<
            Map<String, DatabaseSummaryResultResponse>,
            Map<String, Map<String, dynamic>>
          >(
            databaseSummary,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DatabaseSummaryResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databases': databases,
      'durationInSeconds': durationInSeconds,
      'endedOn': endedOn,
      'exceptionsAndWarnings':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionsAndWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'message': message,
      'migrationReportResult':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationReportResultResponse,
            Map<String, dynamic>
          >(migrationReportResult, (value) => value.toMap()),
      'migrationValidationResult':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationValidationResultResponse,
            Map<String, dynamic>
          >(migrationValidationResult, (value) => value.toMap()),
      'resultType': resultType,
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'sourceServerVersion': sourceServerVersion,
      'startedOn': startedOn,
      'status': status,
      'statusMessage': statusMessage,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseSummary: pulumi.decodeInput(
        map['databaseSummary'],
        (value) => pulumi.decodeObjectMap(
          value,
          DatabaseSummaryResultResponse.fromMap,
        ),
      ),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      durationInSeconds: pulumi.decodeInput(
        map['durationInSeconds'],
        pulumi.decodeNumber,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      migrationReportResult: pulumi.decodeOptionalObjectInput(
        map['migrationReportResult'],
        MigrationReportResultResponse.fromMap,
      ),
      migrationValidationResult: pulumi.decodeOptionalObjectInput(
        map['migrationValidationResult'],
        MigrationValidationResultResponse.fromMap,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
