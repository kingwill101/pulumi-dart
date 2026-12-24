// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HyperVReplicationPolicyAssociation resources.
class const HyperVReplicationPolicyAssociationState({
  /// The ID of the HyperV site to which the policy should be associated. Changing this forces a new association to be created.
  final pulumi.Input<String?>? hypervSiteId,

  /// The name of the replication policy association. Changing this forces a new association to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the HyperV replication policy which to be associated. Changing this forces a new association to be created.
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hypervSiteId': ?hypervSiteId,
      'name': ?name,
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hypervSiteId: pulumi.decodeOptionalInput(
        map['hypervSiteId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
