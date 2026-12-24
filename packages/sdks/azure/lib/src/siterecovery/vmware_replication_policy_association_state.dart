// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VmwareReplicationPolicyAssociation resources.
class const VmwareReplicationPolicyAssociationState({
  /// The name of the replication policy association. Changing this forces a new association to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the VMWare replication policy which to be associated. Changing this forces a new association to be created.
  final pulumi.Input<String?>? policyId,

  /// The ID of the Recovery Service Vault to which the policy should be associated.
  /// Changing this forces a new association to be created.
  final pulumi.Input<String?>? recoveryVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'policyId': ?policyId,
      'recoveryVaultId': ?recoveryVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      recoveryVaultId: pulumi.decodeOptionalInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
