// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration Validation Database level summary result
class const MigrationValidationDatabaseSummaryResultResponse({
  /// Validation end time
  required final pulumi.Input<String> endedOn,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Migration Identifier
  required final pulumi.Input<String> migrationId,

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
      'endedOn': endedOn,
      'id': id,
      'migrationId': migrationId,
      'sourceDatabaseName': sourceDatabaseName,
      'startedOn': startedOn,
      'status': status,
      'targetDatabaseName': targetDatabaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      migrationId: pulumi.decodeInput(map['migrationId'], pulumi.decodeString),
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
