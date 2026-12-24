// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_bgp_peer_status_args_doc}
/// Arguments for getVirtualNetworkGatewayBgpPeerStatus.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_bgp_peer_status_args_doc}
class const GetVirtualNetworkGatewayBgpPeerStatusArgs({
  /// The IP address of the peer to retrieve the status of.
  final pulumi.Input<String?>? peer,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network gateway.
  required final pulumi.Input<String> virtualNetworkGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peer': ?peer,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkGatewayName': virtualNetworkGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peer: pulumi.decodeOptionalInput(map['peer'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayName: pulumi.decodeInput(
        map['virtualNetworkGatewayName'],
        pulumi.decodeString,
      ),
    );
  }
}
