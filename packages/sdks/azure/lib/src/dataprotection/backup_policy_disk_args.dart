// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_disk_retention_rule.dart';

/// {@template pulumi_dataprotection_backup_policy_disk_backup_policy_disk_args_doc}
/// The set of arguments for BackupPolicyDisk.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_policy_disk_backup_policy_disk_args_doc}
class const BackupPolicyDiskArgs({
  /// Specifies a list of repeating time interval. It should follow `ISO 8601` repeating time interval . Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<List<String>> backupRepeatingTimeIntervals,

  /// The duration of default retention rule. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<String> defaultRetentionDuration,

  /// The name which should be used for this Backup Policy Disk. Changing this forces a new Backup Policy Disk to be created.
  final pulumi.Input<String?>? name,

  /// One or more `retentionRule` blocks as defined below. Changing this forces a new Backup Policy Disk to be created.
  final pulumi.Input<List<BackupPolicyDiskRetentionRule>?>? retentionRules,

  /// Specifies the Time Zone which should be used by the backup schedule. Changing this forces a new Backup Policy Disk to be created.
  final pulumi.Input<String?>? timeZone,

  /// The ID of the Backup Vault within which the Backup Policy Disk should exist. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRepeatingTimeIntervals': backupRepeatingTimeIntervals,
      'defaultRetentionDuration': defaultRetentionDuration,
      'name': ?name,
      'retentionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupPolicyDiskRetentionRule>,
            List<Map<String, dynamic>>
          >(
            retentionRules,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyDiskRetentionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': ?timeZone,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRepeatingTimeIntervals: pulumi.decodeInput(
        map['backupRepeatingTimeIntervals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultRetentionDuration: pulumi.decodeInput(
        map['defaultRetentionDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retentionRules: pulumi.decodeOptionalInput(
        map['retentionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyDiskRetentionRule.fromMap,
        ),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
