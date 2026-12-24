// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_custom_bgp_ip_address_ip_configuration.dart';
import 'ipsec_policy.dart';
import 'sub_resource.dart';

/// VpnSiteLinkConnection Resource.
class const VpnSiteLinkConnection({
  /// Expected bandwidth in MBPS.
  final pulumi.Input<int?>? connectionBandwidth,

  /// Dead Peer Detection timeout in seconds for VpnLink connection.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// List of egress NatRules.
  final pulumi.Input<List<SubResource>?>? egressNatRules,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableBgp,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableRateLimiting,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// List of ingress NatRules.
  final pulumi.Input<List<SubResource>?>? ingressNatRules,

  /// The IPSec Policies to be considered by this connection.
  final pulumi.Input<List<IpsecPolicy>?>? ipsecPolicies,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Routing weight for vpn connection.
  final pulumi.Input<int?>? routingWeight,

  /// SharedKey for the vpn connection.
  final pulumi.Input<String?>? sharedKey,

  /// Use local azure ip to initiate connection.
  final pulumi.Input<bool?>? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// Connection protocol used for this connection.
  final pulumi.Input<dynamic>? vpnConnectionProtocolType,

  /// vpnGatewayCustomBgpAddresses used by this connection.
  final pulumi.Input<List<GatewayCustomBgpIpAddressIpConfiguration>?>?
  vpnGatewayCustomBgpAddresses,

  /// Vpn link connection mode.
  final pulumi.Input<dynamic>? vpnLinkConnectionMode,

  /// Id of the connected vpn site link.
  final pulumi.Input<SubResource?>? vpnSiteLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionBandwidth': ?connectionBandwidth,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            egressNatRules,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enableBgp': ?enableBgp,
      'enableRateLimiting': ?enableRateLimiting,
      'id': ?id,
      'ingressNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            ingressNatRules,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ipsecPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpsecPolicy>,
            List<Map<String, dynamic>>
          >(
            ipsecPolicies,
            (value) =>
                pulumi.Input.encodeList<IpsecPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'vpnConnectionProtocolType': ?vpnConnectionProtocolType,
      'vpnGatewayCustomBgpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayCustomBgpIpAddressIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            vpnGatewayCustomBgpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayCustomBgpIpAddressIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnLinkConnectionMode': ?vpnLinkConnectionMode,
      'vpnSiteLink':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(vpnSiteLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionBandwidth: pulumi.decodeOptionalInput(
        map['connectionBandwidth'],
        pulumi.decodeInt,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressNatRules: pulumi.decodeOptionalInput(
        map['egressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      enableRateLimiting: pulumi.decodeOptionalInput(
        map['enableRateLimiting'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ingressNatRules: pulumi.decodeOptionalInput(
        map['ingressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      ipsecPolicies: pulumi.decodeOptionalInput(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicy.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingWeight: pulumi.decodeOptionalInput(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      useLocalAzureIpAddress: pulumi.decodeOptionalInput(
        map['useLocalAzureIpAddress'],
        pulumi.decodeBool,
      ),
      usePolicyBasedTrafficSelectors: pulumi.decodeOptionalInput(
        map['usePolicyBasedTrafficSelectors'],
        pulumi.decodeBool,
      ),
      vpnConnectionProtocolType: pulumi.decodeOptionalInput(
        map['vpnConnectionProtocolType'],
        (value) => value,
      ),
      vpnGatewayCustomBgpAddresses: pulumi.decodeOptionalInput(
        map['vpnGatewayCustomBgpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayCustomBgpIpAddressIpConfiguration.fromMap,
        ),
      ),
      vpnLinkConnectionMode: pulumi.decodeOptionalInput(
        map['vpnLinkConnectionMode'],
        (value) => value,
      ),
      vpnSiteLink: pulumi.decodeOptionalObjectInput(
        map['vpnSiteLink'],
        SubResource.fromMap,
      ),
    );
  }
}
