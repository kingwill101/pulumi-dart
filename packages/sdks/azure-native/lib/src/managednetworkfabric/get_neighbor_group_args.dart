// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_neighbor_group_args_doc}
/// Arguments for getNeighborGroup.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_neighbor_group_args_doc}
class const GetNeighborGroupArgs({
  /// Name of the Neighbor Group.
  required final pulumi.Input<String> neighborGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'neighborGroupName': neighborGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      neighborGroupName: pulumi.decodeInput(
        map['neighborGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
