// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_validation_database_summary_result_response.dart';

class const MigrateSqlServerSqlDbTaskOutputValidationResultResponse({
  /// Migration validation result identifier
  required final pulumi.Input<String> id,

  /// Migration Identifier
  required final pulumi.Input<String> migrationId,

  /// Result type
  /// Expected value is 'MigrationValidationOutput'.
  required final pulumi.Input<String> resultType,

  /// Current status of validation at the migration level. Status from the database validation result status will be aggregated here.
  required final pulumi.Input<String> status,

  /// Validation summary results for each database
  final pulumi.Input<
    Map<String, MigrationValidationDatabaseSummaryResultResponse>?
  >?
  summaryResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'migrationId': migrationId,
      'resultType': resultType,
      'status': status,
      'summaryResults':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, MigrationValidationDatabaseSummaryResultResponse>,
            Map<String, Map<String, dynamic>>
          >(
            summaryResults,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MigrationValidationDatabaseSummaryResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      migrationId: pulumi.decodeInput(map['migrationId'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      summaryResults: pulumi.decodeOptionalInput(
        map['summaryResults'],
        (value) => pulumi.decodeObjectMap(
          value,
          MigrationValidationDatabaseSummaryResultResponse.fromMap,
        ),
      ),
    );
  }
}
