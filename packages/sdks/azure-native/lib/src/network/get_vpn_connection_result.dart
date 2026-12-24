// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipsec_policy_response.dart';
import 'routing_configuration_vpn_connection_response.dart';
import 'sub_resource_response.dart';
import 'traffic_selector_policy_response.dart';
import 'vpn_site_link_connection_response.dart';

/// Result data returned by getVpnConnection.
class const GetVpnConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Expected bandwidth in MBPS.
  final int? connectionBandwidth,

  /// The connection status.
  final String? connectionStatus,

  /// DPD timeout in seconds for vpn connection.
  final int? dpdTimeoutSeconds,

  /// Egress bytes transferred.
  final double? egressBytesTransferred,

  /// EnableBgp flag.
  final bool? enableBgp,

  /// Enable internet security.
  final bool? enableInternetSecurity,

  /// EnableBgp flag.
  final bool? enableRateLimiting,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Ingress bytes transferred.
  final double? ingressBytesTransferred,

  /// The IPSec Policies to be considered by this connection.
  final List<IpsecPolicyResponse>? ipsecPolicies,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the VPN connection resource.
  final String? provisioningState,

  /// Id of the connected vpn site.
  final SubResourceResponse? remoteVpnSite,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final RoutingConfigurationVpnConnectionResponse? routingConfiguration,

  /// Routing weight for vpn connection.
  final int? routingWeight,

  /// SharedKey for the vpn connection.
  final String? sharedKey,

  /// The Traffic Selector Policies to be considered by this connection.
  final List<TrafficSelectorPolicyResponse>? trafficSelectorPolicies,

  /// Use local azure ip to initiate connection.
  final bool? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final bool? usePolicyBasedTrafficSelectors,

  /// Connection protocol used for this connection.
  final String? vpnConnectionProtocolType,

  /// List of all vpn site link connections to the gateway.
  final List<VpnSiteLinkConnectionResponse>? vpnLinkConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionBandwidth': ?connectionBandwidth,
      'connectionStatus': ?connectionStatus,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressBytesTransferred': ?egressBytesTransferred,
      'enableBgp': ?enableBgp,
      'enableInternetSecurity': ?enableInternetSecurity,
      'enableRateLimiting': ?enableRateLimiting,
      'etag': ?etag,
      'id': ?id,
      'ingressBytesTransferred': ?ingressBytesTransferred,
      'ipsecPolicies': ?switch (ipsecPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IpsecPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'provisioningState': ?provisioningState,
      'remoteVpnSite': ?remoteVpnSite?.toMap(),
      'routingConfiguration': ?routingConfiguration?.toMap(),
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'trafficSelectorPolicies': ?switch (trafficSelectorPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrafficSelectorPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'vpnConnectionProtocolType': ?vpnConnectionProtocolType,
      'vpnLinkConnections': ?switch (vpnLinkConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnSiteLinkConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionBandwidth: pulumi.decodeOptional(
        map['connectionBandwidth'],
        pulumi.decodeInt,
      ),
      connectionStatus: pulumi.decodeOptional(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptional(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      egressBytesTransferred: pulumi.decodeOptional(
        map['egressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      enableBgp: pulumi.decodeOptional(map['enableBgp'], pulumi.decodeBool),
      enableInternetSecurity: pulumi.decodeOptional(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      enableRateLimiting: pulumi.decodeOptional(
        map['enableRateLimiting'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressBytesTransferred: pulumi.decodeOptional(
        map['ingressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      ipsecPolicies: pulumi.decodeOptional(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteVpnSite: pulumi.decodeNullableObject(
        map['remoteVpnSite'],
        SubResourceResponse.fromMap,
      ),
      routingConfiguration: pulumi.decodeNullableObject(
        map['routingConfiguration'],
        RoutingConfigurationVpnConnectionResponse.fromMap,
      ),
      routingWeight: pulumi.decodeOptional(
        map['routingWeight'],
        pulumi.decodeInt,
      ),
      sharedKey: pulumi.decodeOptional(map['sharedKey'], pulumi.decodeString),
      trafficSelectorPolicies: pulumi.decodeOptional(
        map['trafficSelectorPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          TrafficSelectorPolicyResponse.fromMap,
        ),
      ),
      useLocalAzureIpAddress: pulumi.decodeOptional(
        map['useLocalAzureIpAddress'],
        pulumi.decodeBool,
      ),
      usePolicyBasedTrafficSelectors: pulumi.decodeOptional(
        map['usePolicyBasedTrafficSelectors'],
        pulumi.decodeBool,
      ),
      vpnConnectionProtocolType: pulumi.decodeOptional(
        map['vpnConnectionProtocolType'],
        pulumi.decodeString,
      ),
      vpnLinkConnections: pulumi.decodeOptional(
        map['vpnLinkConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnSiteLinkConnectionResponse.fromMap,
        ),
      ),
    );
  }
}
