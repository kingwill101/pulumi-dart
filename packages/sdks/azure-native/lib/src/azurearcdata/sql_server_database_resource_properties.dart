// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy.dart';
import 'sql_server_database_resource_properties_backup_information.dart';
import 'sql_server_database_resource_properties_database_options.dart';

/// The properties of Arc Sql Server database resource
class const SqlServerDatabaseResourceProperties({
  final pulumi.Input<SqlServerDatabaseResourcePropertiesBackupInformation?>?
  backupInformation,

  /// The backup profile for the SQL server.
  final pulumi.Input<BackupPolicy?>? backupPolicy,

  /// Collation of the database.
  final pulumi.Input<String?>? collationName,

  /// Compatibility level of the database
  final pulumi.Input<int?>? compatibilityLevel,

  /// Database create mode. PointInTimeRestore: Create a database by restoring a point in time backup of an existing database. sourceDatabaseId and restorePointInTime must be specified.
  final pulumi.Input<dynamic>? createMode,

  /// Total size in MB for the data (mdf and ndf) files for this database.
  final pulumi.Input<double?>? dataFileSizeMB,

  /// Creation date of the database.
  final pulumi.Input<String?>? databaseCreationDate,

  /// List of features that are enabled for the database
  final pulumi.Input<SqlServerDatabaseResourcePropertiesDatabaseOptions?>?
  databaseOptions,

  /// Whether the database is read only or not.
  final pulumi.Input<bool?>? isReadOnly,

  /// Total size in MB for the log (ldf) files for this database.
  final pulumi.Input<double?>? logFileSizeMB,

  /// Status of the database.
  final pulumi.Input<dynamic>? recoveryMode,

  /// Conditional. If createMode is PointInTimeRestore, this value is required. Specifies the point in time (ISO8601 format) of the source database that will be restored to create the new database.
  final pulumi.Input<String?>? restorePointInTime,

  /// Size of the database.
  final pulumi.Input<double?>? sizeMB,

  /// The name of the source database associated with create operation of this database.
  final pulumi.Input<String?>? sourceDatabaseId,

  /// Space left of the database.
  final pulumi.Input<double?>? spaceAvailableMB,

  /// State of the database.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupInformation':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerDatabaseResourcePropertiesBackupInformation,
            Map<String, dynamic>
          >(backupInformation, (value) => value.toMap()),
      'backupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicy,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'collationName': ?collationName,
      'compatibilityLevel': ?compatibilityLevel,
      'createMode': ?createMode,
      'dataFileSizeMB': ?dataFileSizeMB,
      'databaseCreationDate': ?databaseCreationDate,
      'databaseOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerDatabaseResourcePropertiesDatabaseOptions,
            Map<String, dynamic>
          >(databaseOptions, (value) => value.toMap()),
      'isReadOnly': ?isReadOnly,
      'logFileSizeMB': ?logFileSizeMB,
      'recoveryMode': ?recoveryMode,
      'restorePointInTime': ?restorePointInTime,
      'sizeMB': ?sizeMB,
      'sourceDatabaseId': ?sourceDatabaseId,
      'spaceAvailableMB': ?spaceAvailableMB,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupInformation: pulumi.decodeOptionalObjectInput(
        map['backupInformation'],
        SqlServerDatabaseResourcePropertiesBackupInformation.fromMap,
      ),
      backupPolicy: pulumi.decodeOptionalObjectInput(
        map['backupPolicy'],
        BackupPolicy.fromMap,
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
        (value) => value,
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
        SqlServerDatabaseResourcePropertiesDatabaseOptions.fromMap,
      ),
      isReadOnly: pulumi.decodeOptionalInput(
        map['isReadOnly'],
        pulumi.decodeBool,
      ),
      logFileSizeMB: pulumi.decodeOptionalInput(
        map['logFileSizeMB'],
        pulumi.decodeNumber,
      ),
      recoveryMode: pulumi.decodeOptionalInput(
        map['recoveryMode'],
        (value) => value,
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
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
