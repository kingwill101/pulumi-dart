// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_proximity_placement_group_args_doc}
/// Arguments for getProximityPlacementGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_get_proximity_placement_group_args_doc}
class const GetProximityPlacementGroupArgs({
  /// includeColocationStatus=true enables fetching the colocation status of all the resources in the proximity placement group.
  final pulumi.Input<String?>? includeColocationStatus,

  /// The name of the proximity placement group.
  required final pulumi.Input<String> proximityPlacementGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeColocationStatus': ?includeColocationStatus,
      'proximityPlacementGroupName': proximityPlacementGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeColocationStatus: pulumi.decodeOptionalInput(
        map['includeColocationStatus'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupName: pulumi.decodeInput(
        map['proximityPlacementGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
