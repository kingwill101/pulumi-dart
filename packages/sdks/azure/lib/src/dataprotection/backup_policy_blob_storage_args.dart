// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_blob_storage_retention_rule.dart';

/// {@template pulumi_dataprotection_backup_policy_blob_storage_backup_policy_blob_storage_args_doc}
/// The set of arguments for BackupPolicyBlobStorage.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_policy_blob_storage_backup_policy_blob_storage_args_doc}
class const BackupPolicyBlobStorageArgs({
  /// Specifies a list of repeating time interval. It should follow `ISO 8601` repeating time interval. Changing this forces a new Backup Policy Blob Storage to be created.
  final pulumi.Input<List<String>?>? backupRepeatingTimeIntervals,

  /// The name which should be used for this Backup Policy Blob Storage. Changing this forces a new Backup Policy Blob Storage to be created.
  final pulumi.Input<String?>? name,

  /// The duration of operational default retention rule. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy Blob Storage to be created.
  final pulumi.Input<String?>? operationalDefaultRetentionDuration,

  /// One or more `retentionRule` blocks as defined below. Changing this forces a new Backup Policy Blob Storage to be created.
  ///
  /// &gt; **Note:** Setting `retentionRule` also requires setting `vaultDefaultRetentionDuration`.
  final pulumi.Input<List<BackupPolicyBlobStorageRetentionRule>?>?
  retentionRules,

  /// Specifies the Time Zone which should be used by the backup schedule. Changing this forces a new Backup Policy Blob Storage to be created.
  final pulumi.Input<String?>? timeZone,

  /// The duration of vault default retention rule. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy Blob Storage to be created.
  ///
  /// &gt; **Note:** Setting `vaultDefaultRetentionDuration` also requires setting `backupRepeatingTimeIntervals`. At least one of `operationalDefaultRetentionDuration` or `vaultDefaultRetentionDuration` must be specified.
  final pulumi.Input<String?>? vaultDefaultRetentionDuration,

  /// The ID of the Backup Vault within which the Backup Policy Blob Storage should exist. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRepeatingTimeIntervals': ?backupRepeatingTimeIntervals,
      'name': ?name,
      'operationalDefaultRetentionDuration':
          ?operationalDefaultRetentionDuration,
      'retentionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupPolicyBlobStorageRetentionRule>,
            List<Map<String, dynamic>>
          >(
            retentionRules,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyBlobStorageRetentionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': ?timeZone,
      'vaultDefaultRetentionDuration': ?vaultDefaultRetentionDuration,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRepeatingTimeIntervals: pulumi.decodeOptionalInput(
        map['backupRepeatingTimeIntervals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationalDefaultRetentionDuration: pulumi.decodeOptionalInput(
        map['operationalDefaultRetentionDuration'],
        pulumi.decodeString,
      ),
      retentionRules: pulumi.decodeOptionalInput(
        map['retentionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyBlobStorageRetentionRule.fromMap,
        ),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      vaultDefaultRetentionDuration: pulumi.decodeOptionalInput(
        map['vaultDefaultRetentionDuration'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
