// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app.dart';
import 'file_share.dart';
import 'mi_sql_connection_info.dart';
import 'migrate_sql_server_sql_midatabase_input.dart';
import 'sql_connection_info.dart';

/// Input for task that migrates SQL Server databases to Azure SQL Database Managed Instance online scenario.
class const MigrateSqlServerSqlMISyncTaskInput({
  /// Azure Active Directory Application the DMS (classic) instance will use to connect to the target instance of Azure SQL Database Managed Instance and the Azure Storage Account
  required final pulumi.Input<AzureActiveDirectoryApp> azureApp,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShare?>? backupFileShare,

  /// Number of database migrations to start in parallel
  final pulumi.Input<double?>? numberOfParallelDatabaseMigrations,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInput>>
  selectedDatabases,

  /// Connection information for source SQL Server
  required final pulumi.Input<SqlConnectionInfo> sourceConnectionInfo,

  /// Fully qualified resourceId of storage
  required final pulumi.Input<String> storageResourceId,

  /// Connection information for Azure SQL Database Managed Instance
  required final pulumi.Input<MiSqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApp':
          pulumi.Input.mapInputValue<
            AzureActiveDirectoryApp,
            Map<String, dynamic>
          >(azureApp, (value) => value.toMap()),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<FileShare, Map<String, dynamic>>(
            backupFileShare,
            (value) => value.toMap(),
          ),
      'numberOfParallelDatabaseMigrations': ?numberOfParallelDatabaseMigrations,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'storageResourceId': storageResourceId,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<MiSqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApp: pulumi.decodeObjectInput(
        map['azureApp'],
        AzureActiveDirectoryApp.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShare.fromMap,
      ),
      numberOfParallelDatabaseMigrations: pulumi.decodeOptionalInput(
        map['numberOfParallelDatabaseMigrations'],
        pulumi.decodeNumber,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlMIDatabaseInput.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      storageResourceId: pulumi.decodeInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MiSqlConnectionInfo.fromMap,
      ),
    );
  }
}
