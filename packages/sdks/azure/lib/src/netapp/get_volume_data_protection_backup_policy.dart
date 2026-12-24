// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeDataProtectionBackupPolicy({
  /// The Resource ID of the backup policy.
  required final pulumi.Input<String> backupPolicyId,

  /// The Resource ID of the backup backup vault.
  required final pulumi.Input<String> backupVaultId,

  /// Backup policy is enabled or not.
  required final pulumi.Input<bool> policyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'backupVaultId': backupVaultId,
      'policyEnabled': policyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      backupVaultId: pulumi.decodeInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      policyEnabled: pulumi.decodeInput(
        map['policyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
