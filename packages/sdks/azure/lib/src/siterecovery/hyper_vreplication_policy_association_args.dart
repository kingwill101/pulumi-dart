// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_hyper_vreplication_policy_association_hyper_vreplication_policy_association_args_doc}
/// The set of arguments for HyperVReplicationPolicyAssociation.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_hyper_vreplication_policy_association_hyper_vreplication_policy_association_args_doc}
class const HyperVReplicationPolicyAssociationArgs({
  /// The ID of the HyperV site to which the policy should be associated. Changing this forces a new association to be created.
  required final pulumi.Input<String> hypervSiteId,

  /// The name of the replication policy association. Changing this forces a new association to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the HyperV replication policy which to be associated. Changing this forces a new association to be created.
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hypervSiteId': hypervSiteId,
      'name': ?name,
      'policyId': policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hypervSiteId: pulumi.decodeInput(
        map['hypervSiteId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
