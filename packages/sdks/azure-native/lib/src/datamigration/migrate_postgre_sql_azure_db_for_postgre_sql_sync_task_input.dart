// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_database_input.dart';
import 'postgre_sql_connection_info.dart';

/// Input for the task that migrates PostgreSQL databases to Azure Database for PostgreSQL for online migrations
class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInput({
  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// Databases to migrate
  required final pulumi.Input<
    List<MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInput>
  >
  selectedDatabases,

  /// Connection information for source PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfo> sourceConnectionInfo,

  /// Connection information for target Azure Database for PostgreSQL
  required final pulumi.Input<PostgreSqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfo,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfo,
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
          MigratePostgreSqlAzureDbForPostgreSqlSyncDatabaseInput.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        PostgreSqlConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        PostgreSqlConnectionInfo.fromMap,
      ),
    );
  }
}
