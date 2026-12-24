// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume Backup Properties
class const VolumeBackupPropertiesResponse({
  /// Backup Policy Resource ID
  final pulumi.Input<String?>? backupPolicyId,

  /// Backup Vault Resource ID
  final pulumi.Input<String?>? backupVaultId,

  /// Policy Enforced
  final pulumi.Input<bool?>? policyEnforced,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'backupVaultId': ?backupVaultId,
      'policyEnforced': ?policyEnforced,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      backupVaultId: pulumi.decodeOptionalInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      policyEnforced: pulumi.decodeOptionalInput(
        map['policyEnforced'],
        pulumi.decodeBool,
      ),
    );
  }
}
