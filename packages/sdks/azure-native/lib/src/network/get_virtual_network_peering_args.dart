// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_peering_args_doc}
/// Arguments for getVirtualNetworkPeering.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_peering_args_doc}
class const GetVirtualNetworkPeeringArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network.
  required final pulumi.Input<String> virtualNetworkName,

  /// The name of the virtual network peering.
  required final pulumi.Input<String> virtualNetworkPeeringName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualNetworkName': virtualNetworkName,
      'virtualNetworkPeeringName': virtualNetworkPeeringName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
      virtualNetworkPeeringName: pulumi.decodeInput(
        map['virtualNetworkPeeringName'],
        pulumi.decodeString,
      ),
    );
  }
}
