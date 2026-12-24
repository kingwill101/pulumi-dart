// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_placement_policy_args_doc}
/// The set of arguments for PlacementPolicy.
/// {@endtemplate}
/// {@macro pulumi_avs_placement_policy_args_doc}
class const PlacementPolicyArgs({
  /// Name of the cluster
  required final pulumi.Input<String> clusterName,

  /// Name of the placement policy.
  final pulumi.Input<String?>? placementPolicyName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'placementPolicyName': ?placementPolicyName,
      'privateCloudName': privateCloudName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      placementPolicyName: pulumi.decodeOptionalInput(
        map['placementPolicyName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
