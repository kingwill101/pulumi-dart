// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_backup_configuration_backup_retention_setting.dart';

class const GetDatabaseInstancesInstanceSettingBackupConfiguration({
  required final pulumi.Input<
    List<
      GetDatabaseInstancesInstanceSettingBackupConfigurationBackupRetentionSetting
    >
  >
  backupRetentionSettings,

  /// Backup tier that manages the backups for the instance.
  required final pulumi.Input<String> backupTier,

  /// True if binary logging is enabled. If settings.backup_configuration.enabled is false, this must be as well. Can only be used with MySQL.
  required final pulumi.Input<bool> binaryLogEnabled,

  /// True if backup configuration is enabled.
  required final pulumi.Input<bool> enabled,

  /// Location of the backup configuration.
  required final pulumi.Input<String> location,

  /// True if Point-in-time recovery is enabled.
  required final pulumi.Input<bool> pointInTimeRecoveryEnabled,

  /// HH:MM format time indicating when backup configuration starts.
  required final pulumi.Input<String> startTime,

  /// The number of days of transaction logs we retain for point in time restore, from 1-7. (For PostgreSQL Enterprise Plus instances, from 1 to 35.)
  required final pulumi.Input<int> transactionLogRetentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionSettings':
          pulumi.Input.mapInputValue<
            List<
              GetDatabaseInstancesInstanceSettingBackupConfigurationBackupRetentionSetting
            >,
            List<Map<String, dynamic>>
          >(
            backupRetentionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingBackupConfigurationBackupRetentionSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backupTier': backupTier,
      'binaryLogEnabled': binaryLogEnabled,
      'enabled': enabled,
      'location': location,
      'pointInTimeRecoveryEnabled': pointInTimeRecoveryEnabled,
      'startTime': startTime,
      'transactionLogRetentionDays': transactionLogRetentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionSettings: pulumi.decodeInput(
        map['backupRetentionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingBackupConfigurationBackupRetentionSetting
              .fromMap,
        ),
      ),
      backupTier: pulumi.decodeInput(map['backupTier'], pulumi.decodeString),
      binaryLogEnabled: pulumi.decodeInput(
        map['binaryLogEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      pointInTimeRecoveryEnabled: pulumi.decodeInput(
        map['pointInTimeRecoveryEnabled'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      transactionLogRetentionDays: pulumi.decodeInput(
        map['transactionLogRetentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
