// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_network_peering_virtual_network_peering_args_doc}
/// The set of arguments for VirtualNetworkPeering.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_peering_virtual_network_peering_args_doc}
class const VirtualNetworkPeeringArgs({
  /// Controls if forwarded traffic from VMs in the remote virtual network is allowed. Defaults to `false`.
  final pulumi.Input<bool?>? allowForwardedTraffic,

  /// Controls gatewayLinks can be used in the remote virtual network’s link to the local virtual network. Defaults to `false`.
  final pulumi.Input<bool?>? allowGatewayTransit,

  /// Controls if the traffic from the local virtual network can reach the remote virtual network. Defaults to `true`.
  final pulumi.Input<bool?>? allowVirtualNetworkAccess,

  /// A list of local Subnet names that are Subnet peered with remote Virtual Network.
  final pulumi.Input<List<String>?>? localSubnetNames,

  /// The name of the virtual network peering. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies whether only IPv6 address space is peered for Subnet peering. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? onlyIpv6PeeringEnabled,

  /// Specifies whether complete Virtual Network address space is peered. Defaults to `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? peerCompleteVirtualNetworksEnabled,

  /// A list of remote Subnet names from remote Virtual Network that are Subnet peered.
  final pulumi.Input<List<String>?>? remoteSubnetNames,

  /// The full Azure resource ID of the remote virtual network. Changing this forces a new resource to be created.
  required final pulumi.Input<String> remoteVirtualNetworkId,

  /// The name of the resource group in which to create the virtual network peering. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of key values pairs that can be used to sync network routes from the remote virtual network to the local virtual network. See the trigger example for an example on how to set it up.
  final pulumi.Input<Map<String, String>?>? triggers,

  /// Controls if remote gateways can be used on the local virtual network. If the flag is set to `true`, and `allowGatewayTransit` on the remote peering is also `true`, virtual network will use gateways of remote virtual network for transit. Only one peering can have this flag set to `true`. This flag cannot be set if virtual network already has a gateway. Defaults to `false`.
  ///
  /// &gt; **Note:** `useRemoteGateways` must be set to `false` if using Global Virtual Network Peerings.
  final pulumi.Input<bool?>? useRemoteGateways,

  /// The name of the virtual network. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'localSubnetNames': ?localSubnetNames,
      'name': ?name,
      'onlyIpv6PeeringEnabled': ?onlyIpv6PeeringEnabled,
      'peerCompleteVirtualNetworksEnabled': ?peerCompleteVirtualNetworksEnabled,
      'remoteSubnetNames': ?remoteSubnetNames,
      'remoteVirtualNetworkId': remoteVirtualNetworkId,
      'resourceGroupName': resourceGroupName,
      'triggers': ?triggers,
      'useRemoteGateways': ?useRemoteGateways,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowForwardedTraffic: pulumi.decodeOptionalInput(
        map['allowForwardedTraffic'],
        pulumi.decodeBool,
      ),
      allowGatewayTransit: pulumi.decodeOptionalInput(
        map['allowGatewayTransit'],
        pulumi.decodeBool,
      ),
      allowVirtualNetworkAccess: pulumi.decodeOptionalInput(
        map['allowVirtualNetworkAccess'],
        pulumi.decodeBool,
      ),
      localSubnetNames: pulumi.decodeOptionalInput(
        map['localSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      onlyIpv6PeeringEnabled: pulumi.decodeOptionalInput(
        map['onlyIpv6PeeringEnabled'],
        pulumi.decodeBool,
      ),
      peerCompleteVirtualNetworksEnabled: pulumi.decodeOptionalInput(
        map['peerCompleteVirtualNetworksEnabled'],
        pulumi.decodeBool,
      ),
      remoteSubnetNames: pulumi.decodeOptionalInput(
        map['remoteSubnetNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteVirtualNetworkId: pulumi.decodeInput(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useRemoteGateways: pulumi.decodeOptionalInput(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
