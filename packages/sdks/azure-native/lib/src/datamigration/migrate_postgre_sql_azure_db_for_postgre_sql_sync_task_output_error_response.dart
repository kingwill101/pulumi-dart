// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';
import 'sync_migration_database_error_event_response.dart';

class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse({
  /// Migration error
  required final pulumi.Input<ReportableExceptionResponse> error,

  /// List of error events
  final pulumi.Input<List<SyncMigrationDatabaseErrorEventResponse>?>? events,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'ErrorOutput'.
  required final pulumi.Input<String> resultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            ReportableExceptionResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyncMigrationDatabaseErrorEventResponse>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  SyncMigrationDatabaseErrorEventResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'resultType': resultType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        ReportableExceptionResponse.fromMap,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(
          value,
          SyncMigrationDatabaseErrorEventResponse.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
    );
  }
}
