// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_fabric_topology_args_doc}
/// Arguments for getNetworkFabricTopology.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_fabric_topology_args_doc}
class const GetNetworkFabricTopologyArgs({
  /// Name of the Network Fabric.
  required final pulumi.Input<String> networkFabricName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFabricName': networkFabricName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFabricName: pulumi.decodeInput(
        map['networkFabricName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
