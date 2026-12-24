// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_system_properties_db_home_database_properties_database_management_config.dart';
import 'db_system_properties_db_home_database_properties_db_backup_config.dart';

class const DbSystemPropertiesDbHomeDatabaseProperties({
  /// The configuration of the Database Management service.
  /// Structure is documented below.
  final pulumi.Input<
    DbSystemPropertiesDbHomeDatabasePropertiesDatabaseManagementConfig?
  >?
  databaseManagementConfig,

  /// Backup Options for the Database.
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfig?>?
  dbBackupConfig,

  /// The Oracle Database version.
  required final pulumi.Input<String> dbVersion,

  /// (Output)
  /// State of the Database.
  /// Possible values:
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// BACKUP_IN_PROGRESS
  /// UPGRADING
  /// CONVERTING
  /// TERMINATING
  /// TERMINATED
  /// RESTORE_FAILED
  /// FAILED
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseManagementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDbHomeDatabasePropertiesDatabaseManagementConfig,
            Map<String, dynamic>
          >(databaseManagementConfig, (value) => value.toMap()),
      'dbBackupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfig,
            Map<String, dynamic>
          >(dbBackupConfig, (value) => value.toMap()),
      'dbVersion': dbVersion,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseManagementConfig: pulumi.decodeOptionalObjectInput(
        map['databaseManagementConfig'],
        DbSystemPropertiesDbHomeDatabasePropertiesDatabaseManagementConfig
            .fromMap,
      ),
      dbBackupConfig: pulumi.decodeOptionalObjectInput(
        map['dbBackupConfig'],
        DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfig.fromMap,
      ),
      dbVersion: pulumi.decodeInput(map['dbVersion'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
