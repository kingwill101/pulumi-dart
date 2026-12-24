// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app_response.dart';
import 'file_share_response.dart';
import 'mi_sql_connection_info_response.dart';
import 'migrate_sql_server_sql_midatabase_input_response.dart';
import 'sql_connection_info_response.dart';

/// Input for task that migrates SQL Server databases to Azure SQL Database Managed Instance online scenario.
class const MigrateSqlServerSqlMISyncTaskInputResponse({
  /// Azure Active Directory Application the DMS (classic) instance will use to connect to the target instance of Azure SQL Database Managed Instance and the Azure Storage Account
  required final pulumi.Input<AzureActiveDirectoryAppResponse> azureApp,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShareResponse?>? backupFileShare,

  /// Number of database migrations to start in parallel
  final pulumi.Input<double?>? numberOfParallelDatabaseMigrations,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInputResponse>>
  selectedDatabases,

  /// Connection information for source SQL Server
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Fully qualified resourceId of storage
  required final pulumi.Input<String> storageResourceId,

  /// Connection information for Azure SQL Database Managed Instance
  required final pulumi.Input<MiSqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApp':
          pulumi.Input.mapInputValue<
            AzureActiveDirectoryAppResponse,
            Map<String, dynamic>
          >(azureApp, (value) => value.toMap()),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<
            FileShareResponse,
            Map<String, dynamic>
          >(backupFileShare, (value) => value.toMap()),
      'numberOfParallelDatabaseMigrations': ?numberOfParallelDatabaseMigrations,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'storageResourceId': storageResourceId,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            MiSqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApp: pulumi.decodeObjectInput(
        map['azureApp'],
        AzureActiveDirectoryAppResponse.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShareResponse.fromMap,
      ),
      numberOfParallelDatabaseMigrations: pulumi.decodeOptionalInput(
        map['numberOfParallelDatabaseMigrations'],
        pulumi.decodeNumber,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlMIDatabaseInputResponse.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      storageResourceId: pulumi.decodeInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MiSqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
