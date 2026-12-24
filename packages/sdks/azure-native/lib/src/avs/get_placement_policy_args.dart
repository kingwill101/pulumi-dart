// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_placement_policy_args_doc}
/// Arguments for getPlacementPolicy.
/// {@endtemplate}
/// {@macro pulumi_avs_get_placement_policy_args_doc}
class const GetPlacementPolicyArgs({
  /// Name of the cluster
  required final pulumi.Input<String> clusterName,

  /// Name of the placement policy.
  required final pulumi.Input<String> placementPolicyName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'placementPolicyName': placementPolicyName,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      placementPolicyName: pulumi.decodeInput(
        map['placementPolicyName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
