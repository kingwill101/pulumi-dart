// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualNetworkPeering.
class const GetVirtualNetworkPeeringResult({
  /// Controls if forwarded traffic from VMs in the remote virtual network is allowed.
  final bool? allowForwardedTraffic,

  /// Controls gatewayLinks can be used in the remote virtual network’s link to the local virtual network.
  final bool? allowGatewayTransit,

  /// Controls if the traffic from the local virtual network can reach the remote virtual network.
  final bool? allowVirtualNetworkAccess,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Specifies whether only IPv6 address space is peered for Subnet peering.
  final bool? onlyIpv6PeeringEnabled,

  /// Specifies whether complete Virtual Network address space is peered.
  final bool? peerCompleteVirtualNetworksEnabled,

  /// The full Azure resource ID of the remote virtual network.
  final String? remoteVirtualNetworkId,

  /// Controls if remote gateways can be used on the local virtual network.
  final bool? useRemoteGateways,
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'id': ?id,
      'name': ?name,
      'onlyIpv6PeeringEnabled': ?onlyIpv6PeeringEnabled,
      'peerCompleteVirtualNetworksEnabled': ?peerCompleteVirtualNetworksEnabled,
      'remoteVirtualNetworkId': ?remoteVirtualNetworkId,
      'useRemoteGateways': ?useRemoteGateways,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowForwardedTraffic: pulumi.decodeOptional(
        map['allowForwardedTraffic'],
        pulumi.decodeBool,
      ),
      allowGatewayTransit: pulumi.decodeOptional(
        map['allowGatewayTransit'],
        pulumi.decodeBool,
      ),
      allowVirtualNetworkAccess: pulumi.decodeOptional(
        map['allowVirtualNetworkAccess'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onlyIpv6PeeringEnabled: pulumi.decodeOptional(
        map['onlyIpv6PeeringEnabled'],
        pulumi.decodeBool,
      ),
      peerCompleteVirtualNetworksEnabled: pulumi.decodeOptional(
        map['peerCompleteVirtualNetworksEnabled'],
        pulumi.decodeBool,
      ),
      remoteVirtualNetworkId: pulumi.decodeOptional(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      useRemoteGateways: pulumi.decodeOptional(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
