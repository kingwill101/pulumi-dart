// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_info_response.dart';
import 'sql_connection_information_response.dart';
import 'sql_db_migration_status_details_response.dart';
import 'sql_db_offline_configuration_response.dart';

/// Database Migration Resource properties for SQL database.
class const DatabaseMigrationPropertiesSqlDbResponse({
  /// Database migration end time.
  required final pulumi.Input<String> endedOn,

  /// Expected value is 'SqlDb'.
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
  required final pulumi.Input<SqlDbMigrationStatusDetailsResponse>
  migrationStatusDetails,

  /// Offline configuration.
  required final pulumi.Input<SqlDbOfflineConfigurationResponse>
  offlineConfiguration,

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

  /// List of tables to copy.
  final pulumi.Input<List<String>?>? tableList,

  /// Database collation to be used for the target database.
  final pulumi.Input<String?>? targetDatabaseCollation,

  /// Target SQL DB connection details.
  final pulumi.Input<SqlConnectionInformationResponse?>? targetSqlConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
            SqlDbMigrationStatusDetailsResponse,
            Map<String, dynamic>
          >(migrationStatusDetails, (value) => value.toMap()),
      'offlineConfiguration':
          pulumi.Input.mapInputValue<
            SqlDbOfflineConfigurationResponse,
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
      'tableList': ?tableList,
      'targetDatabaseCollation': ?targetDatabaseCollation,
      'targetSqlConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectionInformationResponse,
            Map<String, dynamic>
          >(targetSqlConnection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        SqlDbMigrationStatusDetailsResponse.fromMap,
      ),
      offlineConfiguration: pulumi.decodeObjectInput(
        map['offlineConfiguration'],
        SqlDbOfflineConfigurationResponse.fromMap,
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
      tableList: pulumi.decodeOptionalInput(
        map['tableList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetDatabaseCollation: pulumi.decodeOptionalInput(
        map['targetDatabaseCollation'],
        pulumi.decodeString,
      ),
      targetSqlConnection: pulumi.decodeOptionalObjectInput(
        map['targetSqlConnection'],
        SqlConnectionInformationResponse.fromMap,
      ),
    );
  }
}
