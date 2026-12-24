// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeDataProtectionBackupPolicy({
  /// Resource ID of the backup policy to apply to the volume.
  required final pulumi.Input<String> backupPolicyId,

  /// Resource ID of the backup backup vault to associate this volume to.
  required final pulumi.Input<String> backupVaultId,

  /// Enables the backup policy on the volume, defaults to `true`.
  ///
  /// For more information on Azure NetApp Files Backup feature please see [Understand Azure NetApp Files backup](https://learn.microsoft.com/en-us/azure/azure-netapp-files/backup-introduction)
  final pulumi.Input<bool?>? policyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'backupVaultId': backupVaultId,
      'policyEnabled': ?policyEnabled,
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
      policyEnabled: pulumi.decodeOptionalInput(
        map['policyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
