// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_response.dart';
import 'data_base_migration_response.dart';
import 'sql_server_database_resource_properties_response_backup_information.dart';
import 'sql_server_database_resource_properties_response_database_options.dart';

/// The properties of Arc Sql Server database resource
class const SqlServerDatabaseResourcePropertiesResponse({
  final pulumi.Input<
    SqlServerDatabaseResourcePropertiesResponseBackupInformation?
  >?
  backupInformation,

  /// The backup profile for the SQL server.
  final pulumi.Input<BackupPolicyResponse?>? backupPolicy,

  /// Collation of the database.
  final pulumi.Input<String?>? collationName,

  /// Compatibility level of the database
  final pulumi.Input<int?>? compatibilityLevel,

  /// Database create mode. PointInTimeRestore: Create a database by restoring a point in time backup of an existing database. sourceDatabaseId and restorePointInTime must be specified.
  final pulumi.Input<String?>? createMode,

  /// Total size in MB for the data (mdf and ndf) files for this database.
  final pulumi.Input<double?>? dataFileSizeMB,

  /// Creation date of the database.
  final pulumi.Input<String?>? databaseCreationDate,

  /// List of features that are enabled for the database
  final pulumi.Input<
    SqlServerDatabaseResourcePropertiesResponseDatabaseOptions?
  >?
  databaseOptions,

  /// This records the earliest start date and time that restore is available for this database (ISO8601 format).
  required final pulumi.Input<String> earliestRestoreDate,

  /// Whether the database is read only or not.
  final pulumi.Input<bool?>? isReadOnly,

  /// The time when last successful database upload was performed.
  required final pulumi.Input<String> lastDatabaseUploadTime,

  /// Total size in MB for the log (ldf) files for this database.
  final pulumi.Input<double?>? logFileSizeMB,

  /// Migration related configuration.
  final pulumi.Input<DataBaseMigrationResponse?>? migration,

  /// The provisioning state of the Arc-enabled SQL Server database resource.
  required final pulumi.Input<String> provisioningState,

  /// Status of the database.
  final pulumi.Input<String?>? recoveryMode,

  /// Conditional. If createMode is PointInTimeRestore, this value is required. Specifies the point in time (ISO8601 format) of the source database that will be restored to create the new database.
  final pulumi.Input<String?>? restorePointInTime,

  /// Size of the database.
  final pulumi.Input<double?>? sizeMB,

  /// The name of the source database associated with create operation of this database.
  final pulumi.Input<String?>? sourceDatabaseId,

  /// Space left of the database.
  final pulumi.Input<double?>? spaceAvailableMB,

  /// State of the database.
  final pulumi.Input<String?>? state,

  /// The unique ID of the hybrid machine that this resource belongs to.
  required final pulumi.Input<String> vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupInformation':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerDatabaseResourcePropertiesResponseBackupInformation,
            Map<String, dynamic>
          >(backupInformation, (value) => value.toMap()),
      'backupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyResponse,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'collationName': ?collationName,
      'compatibilityLevel': ?compatibilityLevel,
      'createMode': ?createMode,
      'dataFileSizeMB': ?dataFileSizeMB,
      'databaseCreationDate': ?databaseCreationDate,
      'databaseOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerDatabaseResourcePropertiesResponseDatabaseOptions,
            Map<String, dynamic>
          >(databaseOptions, (value) => value.toMap()),
      'earliestRestoreDate': earliestRestoreDate,
      'isReadOnly': ?isReadOnly,
      'lastDatabaseUploadTime': lastDatabaseUploadTime,
      'logFileSizeMB': ?logFileSizeMB,
      'migration':
          ?pulumi.Input.mapOptionalInputValue<
            DataBaseMigrationResponse,
            Map<String, dynamic>
          >(migration, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'recoveryMode': ?recoveryMode,
      'restorePointInTime': ?restorePointInTime,
      'sizeMB': ?sizeMB,
      'sourceDatabaseId': ?sourceDatabaseId,
      'spaceAvailableMB': ?spaceAvailableMB,
      'state': ?state,
      'vmId': vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupInformation: pulumi.decodeOptionalObjectInput(
        map['backupInformation'],
        SqlServerDatabaseResourcePropertiesResponseBackupInformation.fromMap,
      ),
      backupPolicy: pulumi.decodeOptionalObjectInput(
        map['backupPolicy'],
        BackupPolicyResponse.fromMap,
      ),
      collationName: pulumi.decodeOptionalInput(
        map['collationName'],
        pulumi.decodeString,
      ),
      compatibilityLevel: pulumi.decodeOptionalInput(
        map['compatibilityLevel'],
        pulumi.decodeInt,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      dataFileSizeMB: pulumi.decodeOptionalInput(
        map['dataFileSizeMB'],
        pulumi.decodeNumber,
      ),
      databaseCreationDate: pulumi.decodeOptionalInput(
        map['databaseCreationDate'],
        pulumi.decodeString,
      ),
      databaseOptions: pulumi.decodeOptionalObjectInput(
        map['databaseOptions'],
        SqlServerDatabaseResourcePropertiesResponseDatabaseOptions.fromMap,
      ),
      earliestRestoreDate: pulumi.decodeInput(
        map['earliestRestoreDate'],
        pulumi.decodeString,
      ),
      isReadOnly: pulumi.decodeOptionalInput(
        map['isReadOnly'],
        pulumi.decodeBool,
      ),
      lastDatabaseUploadTime: pulumi.decodeInput(
        map['lastDatabaseUploadTime'],
        pulumi.decodeString,
      ),
      logFileSizeMB: pulumi.decodeOptionalInput(
        map['logFileSizeMB'],
        pulumi.decodeNumber,
      ),
      migration: pulumi.decodeOptionalObjectInput(
        map['migration'],
        DataBaseMigrationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recoveryMode: pulumi.decodeOptionalInput(
        map['recoveryMode'],
        pulumi.decodeString,
      ),
      restorePointInTime: pulumi.decodeOptionalInput(
        map['restorePointInTime'],
        pulumi.decodeString,
      ),
      sizeMB: pulumi.decodeOptionalInput(map['sizeMB'], pulumi.decodeNumber),
      sourceDatabaseId: pulumi.decodeOptionalInput(
        map['sourceDatabaseId'],
        pulumi.decodeString,
      ),
      spaceAvailableMB: pulumi.decodeOptionalInput(
        map['spaceAvailableMB'],
        pulumi.decodeNumber,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
    );
  }
}
