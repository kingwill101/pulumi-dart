// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeBackupConfig({
  /// Specify a single backup policy ID for scheduled backups. Format: `projects/{{projectId}}/locations/{{location}}/backupPolicies/{{backupPolicyName}}`
  final pulumi.Input<List<String>?>? backupPolicies,

  /// ID of the backup vault to use. A backup vault is reqired to create manual or scheduled backups.
  /// Format: `projects/{{projectId}}/locations/{{location}}/backupVaults/{{backupVaultName}}`
  final pulumi.Input<String?>? backupVault,

  /// When set to true, scheduled backup is enabled on the volume. Omit if no backupPolicy is specified.
  final pulumi.Input<bool?>? scheduledBackupEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicies': ?backupPolicies,
      'backupVault': ?backupVault,
      'scheduledBackupEnabled': ?scheduledBackupEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicies: pulumi.decodeOptionalInput(
        map['backupPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupVault: pulumi.decodeOptionalInput(
        map['backupVault'],
        pulumi.decodeString,
      ),
      scheduledBackupEnabled: pulumi.decodeOptionalInput(
        map['scheduledBackupEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
