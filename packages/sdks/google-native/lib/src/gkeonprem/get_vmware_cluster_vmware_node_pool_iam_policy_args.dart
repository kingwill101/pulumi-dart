// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkeonprem_v1_get_vmware_cluster_vmware_node_pool_iam_policy_args_doc}
/// Arguments for getVmwareClusterVmwareNodePoolIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_get_vmware_cluster_vmware_node_pool_iam_policy_args_doc}
class const GetVmwareClusterVmwareNodePoolIamPolicyArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> vmwareClusterId,
  required final pulumi.Input<String> vmwareNodePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'vmwareClusterId': vmwareClusterId,
      'vmwareNodePoolId': vmwareNodePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vmwareClusterId: pulumi.decodeInput(
        map['vmwareClusterId'],
        pulumi.decodeString,
      ),
      vmwareNodePoolId: pulumi.decodeInput(
        map['vmwareNodePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
