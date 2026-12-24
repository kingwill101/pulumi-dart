// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_configuration_response.dart';
import 'error_info_response.dart';
import 'migration_status_details_response.dart';
import 'offline_configuration_response.dart';
import 'sql_connection_information_response.dart';

/// Database Migration Resource properties for SQL Managed Instance.
class const DatabaseMigrationPropertiesSqlMiResponse({
  /// Backup configuration info.
  final pulumi.Input<BackupConfigurationResponse?>? backupConfiguration,

  /// Database migration end time.
  required final pulumi.Input<String> endedOn,

  /// Expected value is 'SqlMi'.
  required final pulumi.Input<String> kind,

  /// Error details in case of migration failure.
  required final pulumi.Input<ErrorInfoResponse> migrationFailureError,

  /// ID for current migration operation.
  final pulumi.Input<String?>? migrationOperationId,

  /// Resource Id of the Migration Service.
  final pulumi.Input<String?>? migrationService,

  /// Migration status.
  required final pulumi.Input<String> migrationStatus,

  /// Detailed migration status. Not included by default.
  required final pulumi.Input<MigrationStatusDetailsResponse>
  migrationStatusDetails,

  /// Offline configuration.
  final pulumi.Input<OfflineConfigurationResponse?>? offlineConfiguration,

  /// Error message for migration provisioning failure, if any.
  final pulumi.Input<String?>? provisioningError,

  /// Provisioning State of migration. ProvisioningState as Succeeded implies that validations have been performed and migration has started.
  required final pulumi.Input<String> provisioningState,

  /// Resource Id of the target resource.
  final pulumi.Input<String?>? scope,

  /// Name of the source database.
  final pulumi.Input<String?>? sourceDatabaseName,

  /// Name of the source sql server.
  required final pulumi.Input<String> sourceServerName,

  /// Source SQL Server connection details.
  final pulumi.Input<SqlConnectionInformationResponse?>? sourceSqlConnection,

  /// Database migration start time.
  required final pulumi.Input<String> startedOn,

  /// Database collation to be used for the target database.
  final pulumi.Input<String?>? targetDatabaseCollation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BackupConfigurationResponse,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'endedOn': endedOn,
      'kind': kind,
      'migrationFailureError':
          pulumi.Input.mapInputValue<ErrorInfoResponse, Map<String, dynamic>>(
            migrationFailureError,
            (value) => value.toMap(),
          ),
      'migrationOperationId': ?migrationOperationId,
      'migrationService': ?migrationService,
      'migrationStatus': migrationStatus,
      'migrationStatusDetails':
          pulumi.Input.mapInputValue<
            MigrationStatusDetailsResponse,
            Map<String, dynamic>
          >(migrationStatusDetails, (value) => value.toMap()),
      'offlineConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OfflineConfigurationResponse,
            Map<String, dynamic>
          >(offlineConfiguration, (value) => value.toMap()),
      'provisioningError': ?provisioningError,
      'provisioningState': provisioningState,
      'scope': ?scope,
      'sourceDatabaseName': ?sourceDatabaseName,
      'sourceServerName': sourceServerName,
      'sourceSqlConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectionInformationResponse,
            Map<String, dynamic>
          >(sourceSqlConnection, (value) => value.toMap()),
      'startedOn': startedOn,
      'targetDatabaseCollation': ?targetDatabaseCollation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        BackupConfigurationResponse.fromMap,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      migrationFailureError: pulumi.decodeObjectInput(
        map['migrationFailureError'],
        ErrorInfoResponse.fromMap,
      ),
      migrationOperationId: pulumi.decodeOptionalInput(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      migrationService: pulumi.decodeOptionalInput(
        map['migrationService'],
        pulumi.decodeString,
      ),
      migrationStatus: pulumi.decodeInput(
        map['migrationStatus'],
        pulumi.decodeString,
      ),
      migrationStatusDetails: pulumi.decodeObjectInput(
        map['migrationStatusDetails'],
        MigrationStatusDetailsResponse.fromMap,
      ),
      offlineConfiguration: pulumi.decodeOptionalObjectInput(
        map['offlineConfiguration'],
        OfflineConfigurationResponse.fromMap,
      ),
      provisioningError: pulumi.decodeOptionalInput(
        map['provisioningError'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sourceDatabaseName: pulumi.decodeOptionalInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      sourceServerName: pulumi.decodeInput(
        map['sourceServerName'],
        pulumi.decodeString,
      ),
      sourceSqlConnection: pulumi.decodeOptionalObjectInput(
        map['sourceSqlConnection'],
        SqlConnectionInformationResponse.fromMap,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      targetDatabaseCollation: pulumi.decodeOptionalInput(
        map['targetDatabaseCollation'],
        pulumi.decodeString,
      ),
    );
  }
}
