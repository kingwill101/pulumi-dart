// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_connection_custom_bgp_addresses.dart';
import 'virtual_network_gateway_connection_ipsec_policy.dart';
import 'virtual_network_gateway_connection_traffic_selector_policy.dart';

/// {@template pulumi_network_virtual_network_gateway_connection_virtual_network_gateway_connection_args_doc}
/// The set of arguments for VirtualNetworkGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_gateway_connection_virtual_network_gateway_connection_args_doc}
class const VirtualNetworkGatewayConnectionArgs({
  /// The authorization key associated with the Express Route Circuit. This field is required only if the type is an ExpressRoute connection.
  final pulumi.Input<String?>? authorizationKey,

  /// If `true`, BGP (Border Gateway Protocol) is enabled for this connection. Defaults to `false`.
  final pulumi.Input<bool?>? bgpEnabled,

  /// Connection mode to use. Possible values are `Default`, `InitiatorOnly` and `ResponderOnly`. Defaults to `Default`. Changing this value will force a resource to be created.
  final pulumi.Input<String?>? connectionMode,

  /// The IKE protocol version to use. Possible values are `IKEv1` and `IKEv2`, values are `IKEv1` and `IKEv2`. Defaults to `IKEv2`. Changing this forces a new resource to be created.
  /// &gt; **Note:** Only valid for `IPSec` connections on virtual network gateways with SKU `VpnGw1`, `VpnGw2`, `VpnGw3`, `VpnGw1AZ`, `VpnGw2AZ` or `VpnGw3AZ`.
  final pulumi.Input<String?>? connectionProtocol,

  /// A `customBgpAddresses` block which is documented below.
  /// The block can only be used on `IPSec` / `activeactive` connections,
  /// For details about see [the relevant section in the Azure documentation](https://docs.microsoft.com/en-us/azure/vpn-gateway/vpn-gateway-howto-aws-bgp).
  final pulumi.Input<VirtualNetworkGatewayConnectionCustomBgpAddresses?>?
  customBgpAddresses,

  /// The dead peer detection timeout of this connection in seconds. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// A list of the egress NAT Rule Ids.
  final pulumi.Input<List<String>?>? egressNatRuleIds,
  final pulumi.Input<bool?>? enableBgp,

  /// The ID of the Express Route Circuit when creating an ExpressRoute connection (i.e. when `type` is `ExpressRoute`). The Express Route Circuit can be in the same or in a different subscription. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? expressRouteCircuitId,

  /// If `true`, data packets will bypass ExpressRoute Gateway for data forwarding This is only valid for ExpressRoute connections.
  final pulumi.Input<bool?>? expressRouteGatewayBypass,

  /// A list of the ingress NAT Rule Ids.
  final pulumi.Input<List<String>?>? ingressNatRuleIds,

  /// A `ipsecPolicy` block which is documented below.
  /// Only a single policy can be defined for a connection. For details on
  /// custom policies refer to [the relevant section in the Azure documentation](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-ipsecikepolicy-rm-powershell).
  final pulumi.Input<VirtualNetworkGatewayConnectionIpsecPolicy?>? ipsecPolicy,

  /// Use private local Azure IP for the connection. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? localAzureIpAddressEnabled,

  /// The ID of the local network gateway when creating Site-to-Site connection (i.e. when `type` is `IPsec`).
  final pulumi.Input<String?>? localNetworkGatewayId,

  /// The location/region where the connection is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the connection. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the peer virtual network gateway when creating a VNet-to-VNet connection (i.e. when `type` is `Vnet2Vnet`). The peer Virtual Network Gateway can be in the same or in a different subscription. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? peerVirtualNetworkGatewayId,

  /// Bypass the Express Route gateway when accessing private-links. When enabled `expressRouteGatewayBypass` must be set to `true`. Defaults to `false`.
  final pulumi.Input<bool?>? privateLinkFastPathEnabled,

  /// The name of the resource group in which to create the connection Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The routing weight. Defaults to `10`.
  final pulumi.Input<int?>? routingWeight,

  /// The shared IPSec key. A key could be provided if a Site-to-Site, VNet-to-VNet or ExpressRoute connection is created.
  final pulumi.Input<String?>? sharedKey,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more `trafficSelectorPolicy` blocks which are documented below.
  /// A `trafficSelectorPolicy` allows to specify a traffic selector policy proposal to be used in a virtual network gateway connection.
  /// For details about traffic selectors refer to [the relevant section in the Azure documentation](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-connect-multiple-policybased-rm-ps).
  final pulumi.Input<VirtualNetworkGatewayConnectionTrafficSelectorPolicy?>?
  trafficSelectorPolicy,

  /// The type of connection. Valid options are `IPsec` (Site-to-Site), `ExpressRoute` (ExpressRoute), and `Vnet2Vnet` (VNet-to-VNet). Each connection type requires different mandatory arguments (refer to the examples above). Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// If `true`, policy-based traffic selectors are enabled for this connection. Enabling policy-based traffic selectors requires an `ipsecPolicy` block. Defaults to `false`.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// The ID of the Virtual Network Gateway in which the connection will be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualNetworkGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'bgpEnabled': ?bgpEnabled,
      'connectionMode': ?connectionMode,
      'connectionProtocol': ?connectionProtocol,
      'customBgpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayConnectionCustomBgpAddresses,
            Map<String, dynamic>
          >(customBgpAddresses, (value) => value.toMap()),
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressNatRuleIds': ?egressNatRuleIds,
      'enableBgp': ?enableBgp,
      'expressRouteCircuitId': ?expressRouteCircuitId,
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'ingressNatRuleIds': ?ingressNatRuleIds,
      'ipsecPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayConnectionIpsecPolicy,
            Map<String, dynamic>
          >(ipsecPolicy, (value) => value.toMap()),
      'localAzureIpAddressEnabled': ?localAzureIpAddressEnabled,
      'localNetworkGatewayId': ?localNetworkGatewayId,
      'location': ?location,
      'name': ?name,
      'peerVirtualNetworkGatewayId': ?peerVirtualNetworkGatewayId,
      'privateLinkFastPathEnabled': ?privateLinkFastPathEnabled,
      'resourceGroupName': resourceGroupName,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'tags': ?tags,
      'trafficSelectorPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayConnectionTrafficSelectorPolicy,
            Map<String, dynamic>
          >(trafficSelectorPolicy, (value) => value.toMap()),
      'type': type,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'virtualNetworkGatewayId': virtualNetworkGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      bgpEnabled: pulumi.decodeOptionalInput(
        map['bgpEnabled'],
        pulumi.decodeBool,
      ),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      connectionProtocol: pulumi.decodeOptionalInput(
        map['connectionProtocol'],
        pulumi.decodeString,
      ),
      customBgpAddresses: pulumi.decodeOptionalObjectInput(
        map['customBgpAddresses'],
        VirtualNetworkGatewayConnectionCustomBgpAddresses.fromMap,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressNatRuleIds: pulumi.decodeOptionalInput(
        map['egressNatRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      expressRouteCircuitId: pulumi.decodeOptionalInput(
        map['expressRouteCircuitId'],
        pulumi.decodeString,
      ),
      expressRouteGatewayBypass: pulumi.decodeOptionalInput(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      ingressNatRuleIds: pulumi.decodeOptionalInput(
        map['ingressNatRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipsecPolicy: pulumi.decodeOptionalObjectInput(
        map['ipsecPolicy'],
        VirtualNetworkGatewayConnectionIpsecPolicy.fromMap,
      ),
      localAzureIpAddressEnabled: pulumi.decodeOptionalInput(
        map['localAzureIpAddressEnabled'],
        pulumi.decodeBool,
      ),
      localNetworkGatewayId: pulumi.decodeOptionalInput(
        map['localNetworkGatewayId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerVirtualNetworkGatewayId: pulumi.decodeOptionalInput(
        map['peerVirtualNetworkGatewayId'],
        pulumi.decodeString,
      ),
      privateLinkFastPathEnabled: pulumi.decodeOptionalInput(
        map['privateLinkFastPathEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingWeight: pulumi.decodeOptionalInput(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficSelectorPolicy: pulumi.decodeOptionalObjectInput(
        map['trafficSelectorPolicy'],
        VirtualNetworkGatewayConnectionTrafficSelectorPolicy.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usePolicyBasedTrafficSelectors: pulumi.decodeOptionalInput(
        map['usePolicyBasedTrafficSelectors'],
        pulumi.decodeBool,
      ),
      virtualNetworkGatewayId: pulumi.decodeInput(
        map['virtualNetworkGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
