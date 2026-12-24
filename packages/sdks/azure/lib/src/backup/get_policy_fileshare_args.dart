// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backup_get_policy_fileshare_get_policy_fileshare_args_doc}
/// Arguments for getPolicyFileshare.
/// {@endtemplate}
/// {@macro pulumi_backup_get_policy_fileshare_get_policy_fileshare_args_doc}
class const GetPolicyFileshareArgs({
  /// Specifies the name of the File Share Backup Policy.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Recovery Services Vault.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which the File Share Backup Policy resides.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
