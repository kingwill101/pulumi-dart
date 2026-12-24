// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_gateway_connection_vpn_link_custom_bgp_address.dart';
import 'vpn_gateway_connection_vpn_link_ipsec_policy.dart';

class const VpnGatewayConnectionVpnLink({
  /// The expected connection bandwidth in MBPS. Defaults to `10`.
  final pulumi.Input<int?>? bandwidthMbps,

  /// Should the BGP be enabled? Defaults to `false`. Changing this forces a new VPN Gateway Connection to be created.
  final pulumi.Input<bool?>? bgpEnabled,

  /// The connection mode of this VPN Link. Possible values are `Default`, `InitiatorOnly` and `ResponderOnly`. Defaults to `Default`.
  final pulumi.Input<String?>? connectionMode,

  /// One or more `customBgpAddress` blocks as defined below.
  final pulumi.Input<List<VpnGatewayConnectionVpnLinkCustomBgpAddress>?>?
  customBgpAddresses,

  /// The dead peer detection timeout of this connection in seconds. Possible values are between `9` and `3600`.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// A list of the egress NAT Rule Ids.
  final pulumi.Input<List<String>?>? egressNatRuleIds,

  /// A list of the ingress NAT Rule Ids.
  final pulumi.Input<List<String>?>? ingressNatRuleIds,

  /// One or more `ipsecPolicy` blocks as defined above.
  final pulumi.Input<List<VpnGatewayConnectionVpnLinkIpsecPolicy>?>?
  ipsecPolicies,

  /// Whether to use local Azure IP to initiate connection? Defaults to `false`.
  final pulumi.Input<bool?>? localAzureIpAddressEnabled,

  /// The name which should be used for this VPN Link Connection.
  required final pulumi.Input<String> name,

  /// Whether to enable policy-based traffic selectors? Defaults to `false`.
  final pulumi.Input<bool?>? policyBasedTrafficSelectorEnabled,

  /// The protocol used for this VPN Link Connection. Possible values are `IKEv1` and `IKEv2`. Defaults to `IKEv2`.
  final pulumi.Input<String?>? protocol,

  /// Should the rate limit be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? ratelimitEnabled,

  /// Routing weight for this VPN Link Connection. Defaults to `0`.
  final pulumi.Input<int?>? routeWeight,

  /// SharedKey for this VPN Link Connection.
  final pulumi.Input<String?>? sharedKey,

  /// The ID of the connected VPN Site Link. Changing this forces a new VPN Gateway Connection to be created.
  required final pulumi.Input<String> vpnSiteLinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthMbps': ?bandwidthMbps,
      'bgpEnabled': ?bgpEnabled,
      'connectionMode': ?connectionMode,
      'customBgpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnGatewayConnectionVpnLinkCustomBgpAddress>,
            List<Map<String, dynamic>>
          >(
            customBgpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  VpnGatewayConnectionVpnLinkCustomBgpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressNatRuleIds': ?egressNatRuleIds,
      'ingressNatRuleIds': ?ingressNatRuleIds,
      'ipsecPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnGatewayConnectionVpnLinkIpsecPolicy>,
            List<Map<String, dynamic>>
          >(
            ipsecPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  VpnGatewayConnectionVpnLinkIpsecPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localAzureIpAddressEnabled': ?localAzureIpAddressEnabled,
      'name': name,
      'policyBasedTrafficSelectorEnabled': ?policyBasedTrafficSelectorEnabled,
      'protocol': ?protocol,
      'ratelimitEnabled': ?ratelimitEnabled,
      'routeWeight': ?routeWeight,
      'sharedKey': ?sharedKey,
      'vpnSiteLinkId': vpnSiteLinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthMbps: pulumi.decodeOptionalInput(
        map['bandwidthMbps'],
        pulumi.decodeInt,
      ),
      bgpEnabled: pulumi.decodeOptionalInput(
        map['bgpEnabled'],
        pulumi.decodeBool,
      ),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      customBgpAddresses: pulumi.decodeOptionalInput(
        map['customBgpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnGatewayConnectionVpnLinkCustomBgpAddress.fromMap,
        ),
      ),
      dpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressNatRuleIds: pulumi.decodeOptionalInput(
        map['egressNatRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ingressNatRuleIds: pulumi.decodeOptionalInput(
        map['ingressNatRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipsecPolicies: pulumi.decodeOptionalInput(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnGatewayConnectionVpnLinkIpsecPolicy.fromMap,
        ),
      ),
      localAzureIpAddressEnabled: pulumi.decodeOptionalInput(
        map['localAzureIpAddressEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyBasedTrafficSelectorEnabled: pulumi.decodeOptionalInput(
        map['policyBasedTrafficSelectorEnabled'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      ratelimitEnabled: pulumi.decodeOptionalInput(
        map['ratelimitEnabled'],
        pulumi.decodeBool,
      ),
      routeWeight: pulumi.decodeOptionalInput(
        map['routeWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      vpnSiteLinkId: pulumi.decodeInput(
        map['vpnSiteLinkId'],
        pulumi.decodeString,
      ),
    );
  }
}
