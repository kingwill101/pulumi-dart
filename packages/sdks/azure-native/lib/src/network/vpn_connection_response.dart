// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipsec_policy_response.dart';
import 'routing_configuration_vpn_gateway_response.dart';
import 'sub_resource_response.dart';
import 'traffic_selector_policy_response.dart';
import 'vpn_site_link_connection_response.dart';

/// VpnConnection Resource.
class const VpnConnectionResponse({
  /// Expected bandwidth in MBPS.
  final pulumi.Input<int?>? connectionBandwidth,

  /// The connection status.
  required final pulumi.Input<String> connectionStatus,

  /// DPD timeout in seconds for vpn connection.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// Egress bytes transferred.
  required final pulumi.Input<double> egressBytesTransferred,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableBgp,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableRateLimiting,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Ingress bytes transferred.
  required final pulumi.Input<double> ingressBytesTransferred,

  /// The IPSec Policies to be considered by this connection.
  final pulumi.Input<List<IpsecPolicyResponse>?>? ipsecPolicies,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the VPN connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Id of the connected vpn site.
  final pulumi.Input<SubResourceResponse?>? remoteVpnSite,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfigurationVpnGatewayResponse?>?
  routingConfiguration,

  /// Routing weight for vpn connection.
  final pulumi.Input<int?>? routingWeight,

  /// SharedKey for the vpn connection.
  final pulumi.Input<String?>? sharedKey,

  /// The Traffic Selector Policies to be considered by this connection.
  final pulumi.Input<List<TrafficSelectorPolicyResponse>?>?
  trafficSelectorPolicies,

  /// Use local azure ip to initiate connection.
  final pulumi.Input<bool?>? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// Connection protocol used for this connection.
  final pulumi.Input<String?>? vpnConnectionProtocolType,

  /// List of all vpn site link connections to the gateway.
  final pulumi.Input<List<VpnSiteLinkConnectionResponse>?>? vpnLinkConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionBandwidth': ?connectionBandwidth,
      'connectionStatus': connectionStatus,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressBytesTransferred': egressBytesTransferred,
      'enableBgp': ?enableBgp,
      'enableInternetSecurity': ?enableInternetSecurity,
      'enableRateLimiting': ?enableRateLimiting,
      'etag': etag,
      'id': ?id,
      'ingressBytesTransferred': ingressBytesTransferred,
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
      'remoteVpnSite':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(remoteVpnSite, (value) => value.toMap()),
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfigurationVpnGatewayResponse,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'trafficSelectorPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficSelectorPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            trafficSelectorPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficSelectorPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'vpnConnectionProtocolType': ?vpnConnectionProtocolType,
      'vpnLinkConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnSiteLinkConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            vpnLinkConnections,
            (value) =>
                pulumi.Input.encodeList<
                  VpnSiteLinkConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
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
      ipsecPolicies: pulumi.decodeOptionalInput(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteVpnSite: pulumi.decodeOptionalObjectInput(
        map['remoteVpnSite'],
        SubResourceResponse.fromMap,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfigurationVpnGatewayResponse.fromMap,
      ),
      routingWeight: pulumi.decodeOptionalInput(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      trafficSelectorPolicies: pulumi.decodeOptionalInput(
        map['trafficSelectorPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficSelectorPolicyResponse.fromMap,
        ),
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
        pulumi.decodeString,
      ),
      vpnLinkConnections: pulumi.decodeOptionalInput(
        map['vpnLinkConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnSiteLinkConnectionResponse.fromMap,
        ),
      ),
    );
  }
}
