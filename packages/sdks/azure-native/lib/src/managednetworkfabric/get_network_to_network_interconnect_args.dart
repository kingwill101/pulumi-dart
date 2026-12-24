// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_to_network_interconnect_args_doc}
/// Arguments for getNetworkToNetworkInterconnect.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_to_network_interconnect_args_doc}
class const GetNetworkToNetworkInterconnectArgs({
  /// Name of the Network Fabric.
  required final pulumi.Input<String> networkFabricName,

  /// Name of the Network to Network Interconnect.
  required final pulumi.Input<String> networkToNetworkInterconnectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFabricName': networkFabricName,
      'networkToNetworkInterconnectName': networkToNetworkInterconnectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFabricName: pulumi.decodeInput(
        map['networkFabricName'],
        pulumi.decodeString,
      ),
      networkToNetworkInterconnectName: pulumi.decodeInput(
        map['networkToNetworkInterconnectName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
