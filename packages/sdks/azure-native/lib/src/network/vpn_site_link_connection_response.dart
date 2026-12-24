// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_custom_bgp_ip_address_ip_configuration_response.dart';
import 'ipsec_policy_response.dart';
import 'sub_resource_response.dart';

/// VpnSiteLinkConnection Resource.
class const VpnSiteLinkConnectionResponse({
  /// Expected bandwidth in MBPS.
  final pulumi.Input<int?>? connectionBandwidth,

  /// The connection status.
  required final pulumi.Input<String> connectionStatus,

  /// Dead Peer Detection timeout in seconds for VpnLink connection.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// Egress bytes transferred.
  required final pulumi.Input<double> egressBytesTransferred,

  /// List of egress NatRules.
  final pulumi.Input<List<SubResourceResponse>?>? egressNatRules,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableBgp,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableRateLimiting,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Ingress bytes transferred.
  required final pulumi.Input<double> ingressBytesTransferred,

  /// List of ingress NatRules.
  final pulumi.Input<List<SubResourceResponse>?>? ingressNatRules,

  /// The IPSec Policies to be considered by this connection.
  final pulumi.Input<List<IpsecPolicyResponse>?>? ipsecPolicies,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the VPN site link connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Routing weight for vpn connection.
  final pulumi.Input<int?>? routingWeight,

  /// SharedKey for the vpn connection.
  final pulumi.Input<String?>? sharedKey,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// Use local azure ip to initiate connection.
  final pulumi.Input<bool?>? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// Connection protocol used for this connection.
  final pulumi.Input<String?>? vpnConnectionProtocolType,

  /// vpnGatewayCustomBgpAddresses used by this connection.
  final pulumi.Input<List<GatewayCustomBgpIpAddressIpConfigurationResponse>?>?
  vpnGatewayCustomBgpAddresses,

  /// Vpn link connection mode.
  final pulumi.Input<String?>? vpnLinkConnectionMode,

  /// Id of the connected vpn site link.
  final pulumi.Input<SubResourceResponse?>? vpnSiteLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionBandwidth': ?connectionBandwidth,
      'connectionStatus': connectionStatus,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressBytesTransferred': egressBytesTransferred,
      'egressNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            egressNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableBgp': ?enableBgp,
      'enableRateLimiting': ?enableRateLimiting,
      'etag': etag,
      'id': ?id,
      'ingressBytesTransferred': ingressBytesTransferred,
      'ingressNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            ingressNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipsecPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpsecPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            ipsecPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  IpsecPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'provisioningState': provisioningState,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'type': type,
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'vpnConnectionProtocolType': ?vpnConnectionProtocolType,
      'vpnGatewayCustomBgpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayCustomBgpIpAddressIpConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            vpnGatewayCustomBgpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayCustomBgpIpAddressIpConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnLinkConnectionMode': ?vpnLinkConnectionMode,
      'vpnSiteLink':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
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
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressBytesTransferred: pulumi.decodeInput(
        map['egressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      egressNatRules: pulumi.decodeOptionalInput(
        map['egressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      enableRateLimiting: pulumi.decodeOptionalInput(
        map['enableRateLimiting'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ingressBytesTransferred: pulumi.decodeInput(
        map['ingressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      ingressNatRules: pulumi.decodeOptionalInput(
        map['ingressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      ipsecPolicies: pulumi.decodeOptionalInput(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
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
        pulumi.decodeString,
      ),
      vpnGatewayCustomBgpAddresses: pulumi.decodeOptionalInput(
        map['vpnGatewayCustomBgpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayCustomBgpIpAddressIpConfigurationResponse.fromMap,
        ),
      ),
      vpnLinkConnectionMode: pulumi.decodeOptionalInput(
        map['vpnLinkConnectionMode'],
        pulumi.decodeString,
      ),
      vpnSiteLink: pulumi.decodeOptionalObjectInput(
        map['vpnSiteLink'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
