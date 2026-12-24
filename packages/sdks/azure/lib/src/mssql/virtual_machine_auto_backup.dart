// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_auto_backup_manual_schedule.dart';

class const VirtualMachineAutoBackup({
  final pulumi.Input<bool?>? encryptionEnabled,

  /// Encryption password to use. Setting a password will enable encryption.
  final pulumi.Input<String?>? encryptionPassword,

  /// A `manualSchedule` block as documented below. When this block is present, the schedule type is set to `Manual`. Without this block, the schedule type is set to `Automated`.
  final pulumi.Input<VirtualMachineAutoBackupManualSchedule?>? manualSchedule,

  /// Retention period of backups, in days. Valid values are from `1` to `30`.
  required final pulumi.Input<int> retentionPeriodInDays,

  /// Access key for the storage account where backups will be kept.
  required final pulumi.Input<String> storageAccountAccessKey,

  /// Blob endpoint for the storage account where backups will be kept.
  required final pulumi.Input<String> storageBlobEndpoint,

  /// Include or exclude system databases from auto backup.
  final pulumi.Input<bool?>? systemDatabasesBackupEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionEnabled': ?encryptionEnabled,
      'encryptionPassword': ?encryptionPassword,
      'manualSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAutoBackupManualSchedule,
            Map<String, dynamic>
          >(manualSchedule, (value) => value.toMap()),
      'retentionPeriodInDays': retentionPeriodInDays,
      'storageAccountAccessKey': storageAccountAccessKey,
      'storageBlobEndpoint': storageBlobEndpoint,
      'systemDatabasesBackupEnabled': ?systemDatabasesBackupEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionEnabled: pulumi.decodeOptionalInput(
        map['encryptionEnabled'],
        pulumi.decodeBool,
      ),
      encryptionPassword: pulumi.decodeOptionalInput(
        map['encryptionPassword'],
        pulumi.decodeString,
      ),
      manualSchedule: pulumi.decodeOptionalObjectInput(
        map['manualSchedule'],
        VirtualMachineAutoBackupManualSchedule.fromMap,
      ),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      storageAccountAccessKey: pulumi.decodeInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageBlobEndpoint: pulumi.decodeInput(
        map['storageBlobEndpoint'],
        pulumi.decodeString,
      ),
      systemDatabasesBackupEnabled: pulumi.decodeOptionalInput(
        map['systemDatabasesBackupEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
