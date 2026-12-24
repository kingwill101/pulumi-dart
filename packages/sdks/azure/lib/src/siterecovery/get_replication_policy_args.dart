// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_get_replication_policy_get_replication_policy_args_doc}
/// Arguments for getReplicationPolicy.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_get_replication_policy_get_replication_policy_args_doc}
class const GetReplicationPolicyArgs({
  /// Specifies the name of the Azure Site Recovery replication policy.
  required final pulumi.Input<String> name,

  /// The name of the Recovery Services Vault that the Azure Site Recovery replication policy is associated witth.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which the associated Azure Site Recovery replication policy resides.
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
