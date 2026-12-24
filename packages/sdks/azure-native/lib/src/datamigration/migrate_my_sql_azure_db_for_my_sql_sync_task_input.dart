// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_my_sql_azure_db_for_my_sql_sync_database_input.dart';
import 'my_sql_connection_info.dart';

/// Input for the task that migrates MySQL databases to Azure Database for MySQL for online migrations
class const MigrateMySqlAzureDbForMySqlSyncTaskInput({
  /// Databases to migrate
  required final pulumi.Input<
    List<MigrateMySqlAzureDbForMySqlSyncDatabaseInput>
  >
  selectedDatabases,

  /// Connection information for source MySQL
  required final pulumi.Input<MySqlConnectionInfo> sourceConnectionInfo,

  /// Connection information for target Azure Database for MySQL
  required final pulumi.Input<MySqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateMySqlAzureDbForMySqlSyncDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateMySqlAzureDbForMySqlSyncDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<MySqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<MySqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateMySqlAzureDbForMySqlSyncDatabaseInput.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        MySqlConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MySqlConnectionInfo.fromMap,
      ),
    );
  }
}
