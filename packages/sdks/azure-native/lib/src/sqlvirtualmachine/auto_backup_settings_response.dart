// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure backups for databases in your SQL virtual machine.
class const AutoBackupSettingsResponse({
  /// Backup schedule type.
  final pulumi.Input<String?>? backupScheduleType,

  /// Include or exclude system databases from auto backup.
  final pulumi.Input<bool?>? backupSystemDbs,

  /// Days of the week for the backups when FullBackupFrequency is set to Weekly.
  final pulumi.Input<List<String>?>? daysOfWeek,

  /// Enable or disable autobackup on SQL virtual machine.
  final pulumi.Input<bool?>? enable,

  /// Enable or disable encryption for backup on SQL virtual machine.
  final pulumi.Input<bool?>? enableEncryption,

  /// Frequency of full backups. In both cases, full backups begin during the next scheduled time window.
  final pulumi.Input<String?>? fullBackupFrequency,

  /// Start time of a given day during which full backups can take place. 0-23 hours.
  final pulumi.Input<int?>? fullBackupStartTime,

  /// Duration of the time window of a given day during which full backups can take place. 1-23 hours.
  final pulumi.Input<int?>? fullBackupWindowHours,

  /// Frequency of log backups. 5-60 minutes.
  final pulumi.Input<int?>? logBackupFrequency,

  /// Retention period of backup: 1-90 days.
  final pulumi.Input<int?>? retentionPeriod,

  /// Storage account url where backup will be taken to.
  final pulumi.Input<String?>? storageAccountUrl,

  /// Storage container name where backup will be taken to.
  final pulumi.Input<String?>? storageContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupScheduleType': ?backupScheduleType,
      'backupSystemDbs': ?backupSystemDbs,
      'daysOfWeek': ?daysOfWeek,
      'enable': ?enable,
      'enableEncryption': ?enableEncryption,
      'fullBackupFrequency': ?fullBackupFrequency,
      'fullBackupStartTime': ?fullBackupStartTime,
      'fullBackupWindowHours': ?fullBackupWindowHours,
      'logBackupFrequency': ?logBackupFrequency,
      'retentionPeriod': ?retentionPeriod,
      'storageAccountUrl': ?storageAccountUrl,
      'storageContainerName': ?storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupScheduleType: pulumi.decodeOptionalInput(
        map['backupScheduleType'],
        pulumi.decodeString,
      ),
      backupSystemDbs: pulumi.decodeOptionalInput(
        map['backupSystemDbs'],
        pulumi.decodeBool,
      ),
      daysOfWeek: pulumi.decodeOptionalInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      enableEncryption: pulumi.decodeOptionalInput(
        map['enableEncryption'],
        pulumi.decodeBool,
      ),
      fullBackupFrequency: pulumi.decodeOptionalInput(
        map['fullBackupFrequency'],
        pulumi.decodeString,
      ),
      fullBackupStartTime: pulumi.decodeOptionalInput(
        map['fullBackupStartTime'],
        pulumi.decodeInt,
      ),
      fullBackupWindowHours: pulumi.decodeOptionalInput(
        map['fullBackupWindowHours'],
        pulumi.decodeInt,
      ),
      logBackupFrequency: pulumi.decodeOptionalInput(
        map['logBackupFrequency'],
        pulumi.decodeInt,
      ),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      storageAccountUrl: pulumi.decodeOptionalInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
