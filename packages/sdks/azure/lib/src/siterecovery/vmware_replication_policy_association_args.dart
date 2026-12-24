// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_vmware_replication_policy_association_vmware_replication_policy_association_args_doc}
/// The set of arguments for VmwareReplicationPolicyAssociation.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_vmware_replication_policy_association_vmware_replication_policy_association_args_doc}
class const VmwareReplicationPolicyAssociationArgs({
  /// The name of the replication policy association. Changing this forces a new association to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the VMWare replication policy which to be associated. Changing this forces a new association to be created.
  required final pulumi.Input<String> policyId,

  /// The ID of the Recovery Service Vault to which the policy should be associated.
  /// Changing this forces a new association to be created.
  required final pulumi.Input<String> recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'policyId': policyId,
      'recoveryVaultId': recoveryVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      recoveryVaultId: pulumi.decodeInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
