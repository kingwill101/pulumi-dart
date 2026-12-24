// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_database_input_response.dart';
import 'postgre_sql_connection_info_response.dart';

/// Input for the task that migrates PostgreSQL databases to Azure Database for PostgreSQL for online migrations
class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInputResponse({
  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// Databases to migrate
  required final pulumi.Input<
    List<MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInputResponse>
  >
  selectedDatabases,

  /// Connection information for source PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfoResponse>
  sourceConnectionInfo,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Connection information for target Azure Database for PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfoResponse>
  targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<
              MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInputResponse
            >,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'startedOn': startedOn,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInputResponse
              .fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        PostgreSqlConnectionInfoResponse.fromMap,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        PostgreSqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
