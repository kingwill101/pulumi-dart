// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_configuration.dart';
import 'offline_configuration.dart';
import 'sql_connection_information.dart';

/// Database Migration Resource properties for SQL Managed Instance.
class const DatabaseMigrationPropertiesSqlMi({
  /// Backup configuration info.
  final pulumi.Input<BackupConfiguration?>? backupConfiguration,

  /// Expected value is 'SqlMi'.
  required final pulumi.Input<String> kind,

  /// ID for current migration operation.
  final pulumi.Input<String?>? migrationOperationId,

  /// Resource Id of the Migration Service.
  final pulumi.Input<String?>? migrationService,

  /// Offline configuration.
  final pulumi.Input<OfflineConfiguration?>? offlineConfiguration,

  /// Error message for migration provisioning failure, if any.
  final pulumi.Input<String?>? provisioningError,

  /// Resource Id of the target resource.
  final pulumi.Input<String?>? scope,

  /// Name of the source database.
  final pulumi.Input<String?>? sourceDatabaseName,

  /// Source SQL Server connection details.
  final pulumi.Input<SqlConnectionInformation?>? sourceSqlConnection,

  /// Database collation to be used for the target database.
  final pulumi.Input<String?>? targetDatabaseCollation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BackupConfiguration,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'kind': kind,
      'migrationOperationId': ?migrationOperationId,
      'migrationService': ?migrationService,
      'offlineConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OfflineConfiguration,
            Map<String, dynamic>
          >(offlineConfiguration, (value) => value.toMap()),
      'provisioningError': ?provisioningError,
      'scope': ?scope,
      'sourceDatabaseName': ?sourceDatabaseName,
      'sourceSqlConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectionInformation,
            Map<String, dynamic>
          >(sourceSqlConnection, (value) => value.toMap()),
      'targetDatabaseCollation': ?targetDatabaseCollation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        BackupConfiguration.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      migrationOperationId: pulumi.decodeOptionalInput(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      migrationService: pulumi.decodeOptionalInput(
        map['migrationService'],
        pulumi.decodeString,
      ),
      offlineConfiguration: pulumi.decodeOptionalObjectInput(
        map['offlineConfiguration'],
        OfflineConfiguration.fromMap,
      ),
      provisioningError: pulumi.decodeOptionalInput(
        map['provisioningError'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sourceDatabaseName: pulumi.decodeOptionalInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      sourceSqlConnection: pulumi.decodeOptionalObjectInput(
        map['sourceSqlConnection'],
        SqlConnectionInformation.fromMap,
      ),
      targetDatabaseCollation: pulumi.decodeOptionalInput(
        map['targetDatabaseCollation'],
        pulumi.decodeString,
      ),
    );
  }
}
