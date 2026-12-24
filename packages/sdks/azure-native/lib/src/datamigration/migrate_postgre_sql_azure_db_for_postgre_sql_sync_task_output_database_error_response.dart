// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_migration_database_error_event_response.dart';

class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse({
  /// Error message
  final pulumi.Input<String?>? errorMessage,

  /// List of error events.
  final pulumi.Input<List<SyncMigrationDatabaseErrorEventResponse>?>? events,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'DatabaseLevelErrorOutput'.
  required final pulumi.Input<String> resultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': ?errorMessage,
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
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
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
