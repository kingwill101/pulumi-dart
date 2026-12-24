// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure backups for databases in your SQL virtual machine.
class const AutoBackupSettings({
  /// Backup schedule type.
  final pulumi.Input<dynamic>? backupScheduleType,

  /// Include or exclude system databases from auto backup.
  final pulumi.Input<bool?>? backupSystemDbs,

  /// Days of the week for the backups when FullBackupFrequency is set to Weekly.
  final pulumi.Input<List<dynamic>?>? daysOfWeek,

  /// Enable or disable autobackup on SQL virtual machine.
  final pulumi.Input<bool?>? enable,

  /// Enable or disable encryption for backup on SQL virtual machine.
  final pulumi.Input<bool?>? enableEncryption,

  /// Frequency of full backups. In both cases, full backups begin during the next scheduled time window.
  final pulumi.Input<dynamic>? fullBackupFrequency,

  /// Start time of a given day during which full backups can take place. 0-23 hours.
  final pulumi.Input<int?>? fullBackupStartTime,

  /// Duration of the time window of a given day during which full backups can take place. 1-23 hours.
  final pulumi.Input<int?>? fullBackupWindowHours,

  /// Frequency of log backups. 5-60 minutes.
  final pulumi.Input<int?>? logBackupFrequency,

  /// Password for encryption on backup.
  final pulumi.Input<String?>? password,

  /// Retention period of backup: 1-90 days.
  final pulumi.Input<int?>? retentionPeriod,

  /// Storage account key where backup will be taken to.
  final pulumi.Input<String?>? storageAccessKey,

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
      'password': ?password,
      'retentionPeriod': ?retentionPeriod,
      'storageAccessKey': ?storageAccessKey,
      'storageAccountUrl': ?storageAccountUrl,
      'storageContainerName': ?storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupScheduleType: pulumi.decodeOptionalInput(
        map['backupScheduleType'],
        (value) => value,
      ),
      backupSystemDbs: pulumi.decodeOptionalInput(
        map['backupSystemDbs'],
        pulumi.decodeBool,
      ),
      daysOfWeek: pulumi.decodeOptionalInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      enableEncryption: pulumi.decodeOptionalInput(
        map['enableEncryption'],
        pulumi.decodeBool,
      ),
      fullBackupFrequency: pulumi.decodeOptionalInput(
        map['fullBackupFrequency'],
        (value) => value,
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
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      storageAccessKey: pulumi.decodeOptionalInput(
        map['storageAccessKey'],
        pulumi.decodeString,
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
