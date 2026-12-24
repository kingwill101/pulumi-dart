// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_connection_ipsec_policy.dart';
import 'get_gateway_connection_traffic_selector_policy.dart';

/// Result data returned by getGatewayConnection.
class const GetGatewayConnectionResult({
  /// The authorization key associated with the
  /// Express Route Circuit. This field is present only if the type is an
  /// ExpressRoute connection.
  final String? authorizationKey,
  final String? connectionProtocol,

  /// The dead peer detection timeout of this connection in seconds.
  final int? dpdTimeoutSeconds,
  final int? egressBytesTransferred,

  /// If `true`, BGP (Border Gateway Protocol) is enabled
  /// for this connection.
  final bool? enableBgp,

  /// The ID of the Express Route Circuit
  /// (i.e. when `type` is `ExpressRoute`).
  final String? expressRouteCircuitId,

  /// If `true`, data packets will bypass ExpressRoute Gateway for data forwarding. This is only valid for ExpressRoute connections.
  final bool? expressRouteGatewayBypass,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final int? ingressBytesTransferred,

  /// (Optional) A `ipsecPolicy` block which is documented below.
  /// Only a single policy can be defined for a connection. For details on
  /// custom policies refer to [the relevant section in the Azure documentation](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-ipsecikepolicy-rm-powershell).
  final List<GetGatewayConnectionIpsecPolicy>? ipsecPolicies,

  /// Use private local Azure IP for the connection.
  final bool? localAzureIpAddressEnabled,

  /// The ID of the local network gateway
  /// when a Site-to-Site connection (i.e. when `type` is `IPsec`).
  final String? localNetworkGatewayId,

  /// The location/region where the connection is
  /// located.
  final String? location,
  final String? name,

  /// The ID of the peer virtual
  /// network gateway when a VNet-to-VNet connection (i.e. when `type`
  /// is `Vnet2Vnet`).
  final String? peerVirtualNetworkGatewayId,

  /// If `true`, data packets will bypass the Express Route gateway when accessing private-links.
  /// This is only valid for ExpressRoute connections, on the conditions described in [the relevant section in the Azure documentation](https://learn.microsoft.com/en-us/azure/expressroute/expressroute-howto-linkvnet-arm#fastpath-virtual-network-peering-user-defined-routes-udrs-and-private-link-support-for-expressroute-direct-connections)
  final bool? privateLinkFastPathEnabled,
  final String? resourceGroupName,
  final String? resourceGuid,

  /// The routing weight.
  final int? routingWeight,

  /// The shared IPSec key.
  final String? sharedKey,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// One or more `trafficSelectorPolicy` blocks which are documented below.
  /// A `trafficSelectorPolicy` allows to specify a traffic selector policy proposal to be used in a virtual network gateway connection.
  /// For details about traffic selectors refer to [the relevant section in the Azure documentation](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-connect-multiple-policybased-rm-ps).
  final List<GetGatewayConnectionTrafficSelectorPolicy>?
  trafficSelectorPolicies,

  /// The type of connection. Valid options are `IPsec`
  /// (Site-to-Site), `ExpressRoute` (ExpressRoute), and `Vnet2Vnet` (VNet-to-VNet).
  final String? type,

  /// If `true`, policy-based traffic
  /// selectors are enabled for this connection. Enabling policy-based traffic
  /// selectors requires an `ipsecPolicy` block.
  final bool? usePolicyBasedTrafficSelectors,

  /// The ID of the Virtual Network Gateway
  /// in which the connection is created.
  final String? virtualNetworkGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'connectionProtocol': ?connectionProtocol,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressBytesTransferred': ?egressBytesTransferred,
      'enableBgp': ?enableBgp,
      'expressRouteCircuitId': ?expressRouteCircuitId,
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'id': ?id,
      'ingressBytesTransferred': ?ingressBytesTransferred,
      'ipsecPolicies': ?switch (ipsecPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGatewayConnectionIpsecPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'localAzureIpAddressEnabled': ?localAzureIpAddressEnabled,
      'localNetworkGatewayId': ?localNetworkGatewayId,
      'location': ?location,
      'name': ?name,
      'peerVirtualNetworkGatewayId': ?peerVirtualNetworkGatewayId,
      'privateLinkFastPathEnabled': ?privateLinkFastPathEnabled,
      'resourceGroupName': ?resourceGroupName,
      'resourceGuid': ?resourceGuid,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'tags': ?tags,
      'trafficSelectorPolicies': ?switch (trafficSelectorPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGatewayConnectionTrafficSelectorPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'virtualNetworkGatewayId': ?virtualNetworkGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      connectionProtocol: pulumi.decodeOptional(
        map['connectionProtocol'],
        pulumi.decodeString,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptional(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressBytesTransferred: pulumi.decodeOptional(
        map['egressBytesTransferred'],
        pulumi.decodeInt,
      ),
      enableBgp: pulumi.decodeOptional(map['enableBgp'], pulumi.decodeBool),
      expressRouteCircuitId: pulumi.decodeOptional(
        map['expressRouteCircuitId'],
        pulumi.decodeString,
      ),
      expressRouteGatewayBypass: pulumi.decodeOptional(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressBytesTransferred: pulumi.decodeOptional(
        map['ingressBytesTransferred'],
        pulumi.decodeInt,
      ),
      ipsecPolicies: pulumi.decodeOptional(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayConnectionIpsecPolicy.fromMap,
        ),
      ),
      localAzureIpAddressEnabled: pulumi.decodeOptional(
        map['localAzureIpAddressEnabled'],
        pulumi.decodeBool,
      ),
      localNetworkGatewayId: pulumi.decodeOptional(
        map['localNetworkGatewayId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerVirtualNetworkGatewayId: pulumi.decodeOptional(
        map['peerVirtualNetworkGatewayId'],
        pulumi.decodeString,
      ),
      privateLinkFastPathEnabled: pulumi.decodeOptional(
        map['privateLinkFastPathEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      routingWeight: pulumi.decodeOptional(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptional(map['sharedKey'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficSelectorPolicies: pulumi.decodeOptional(
        map['trafficSelectorPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayConnectionTrafficSelectorPolicy.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usePolicyBasedTrafficSelectors: pulumi.decodeOptional(
        map['usePolicyBasedTrafficSelectors'],
        pulumi.decodeBool,
      ),
      virtualNetworkGatewayId: pulumi.decodeOptional(
        map['virtualNetworkGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
