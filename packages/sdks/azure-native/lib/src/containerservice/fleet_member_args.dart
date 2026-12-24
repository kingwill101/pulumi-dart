// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_fleet_member_args_doc}
/// The set of arguments for FleetMember.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_member_args_doc}
class const FleetMemberArgs({
  /// The ARM resource id of the cluster that joins the Fleet. Must be a valid Azure resource id. e.g.: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ContainerService/managedClusters/{clusterName}'.
  required final pulumi.Input<String> clusterResourceId,

  /// The name of the Fleet member resource.
  final pulumi.Input<String?>? fleetMemberName,

  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The group this member belongs to for multi-cluster update management.
  final pulumi.Input<String?>? group,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterResourceId': clusterResourceId,
      'fleetMemberName': ?fleetMemberName,
      'fleetName': fleetName,
      'group': ?group,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterResourceId: pulumi.decodeInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      fleetMemberName: pulumi.decodeOptionalInput(
        map['fleetMemberName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
