// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_custom_bgp_ip_address_ip_configuration_response.dart';
import 'ipsec_policy_response.dart';
import 'local_network_gateway_response.dart';
import 'sub_resource_response.dart';
import 'traffic_selector_policy_response.dart';
import 'tunnel_connection_health_response.dart';
import 'virtual_network_gateway_response.dart';

/// Result data returned by getVirtualNetworkGatewayConnection.
class const GetVirtualNetworkGatewayConnectionResult({
  /// The authorizationKey.
  final String? authorizationKey,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connection mode for this connection.
  final String? connectionMode,

  /// Connection protocol used for this connection.
  final String? connectionProtocol,

  /// Virtual Network Gateway connection status.
  final String? connectionStatus,

  /// Gateway connection type.
  final String? connectionType,

  /// The dead peer detection timeout of this connection in seconds.
  final int? dpdTimeoutSeconds,

  /// The egress bytes transferred in this connection.
  final double? egressBytesTransferred,

  /// List of egress NatRules.
  final List<SubResourceResponse>? egressNatRules,

  /// EnableBgp flag.
  final bool? enableBgp,

  /// Bypass the ExpressRoute gateway when accessing private-links. ExpressRoute FastPath (expressRouteGatewayBypass) must be enabled.
  final bool? enablePrivateLinkFastPath,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Bypass ExpressRoute Gateway for data forwarding.
  final bool? expressRouteGatewayBypass,

  /// GatewayCustomBgpIpAddresses to be used for virtual network gateway Connection.
  final List<GatewayCustomBgpIpAddressIpConfigurationResponse>?
  gatewayCustomBgpIpAddresses,

  /// Resource ID.
  final String? id,

  /// The ingress bytes transferred in this connection.
  final double? ingressBytesTransferred,

  /// List of ingress NatRules.
  final List<SubResourceResponse>? ingressNatRules,

  /// The IPSec Policies to be considered by this connection.
  final List<IpsecPolicyResponse>? ipsecPolicies,

  /// The reference to local network gateway resource.
  final LocalNetworkGatewayResponse? localNetworkGateway2,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The reference to peerings resource.
  final SubResourceResponse? peer,

  /// The provisioning state of the virtual network gateway connection resource.
  final String? provisioningState,

  /// The resource GUID property of the virtual network gateway connection resource.
  final String? resourceGuid,

  /// The routing weight.
  final int? routingWeight,

  /// The IPSec shared key.
  final String? sharedKey,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The Traffic Selector Policies to be considered by this connection.
  final List<TrafficSelectorPolicyResponse>? trafficSelectorPolicies,

  /// Collection of all tunnels' connection health status.
  final List<TunnelConnectionHealthResponse>? tunnelConnectionStatus,

  /// Resource type.
  final String? type,

  /// Use private local Azure IP for the connection.
  final bool? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final bool? usePolicyBasedTrafficSelectors,

  /// The reference to virtual network gateway resource.
  final VirtualNetworkGatewayResponse? virtualNetworkGateway1,

  /// The reference to virtual network gateway resource.
  final VirtualNetworkGatewayResponse? virtualNetworkGateway2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'azureApiVersion': ?azureApiVersion,
      'connectionMode': ?connectionMode,
      'connectionProtocol': ?connectionProtocol,
      'connectionStatus': ?connectionStatus,
      'connectionType': ?connectionType,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'egressBytesTransferred': ?egressBytesTransferred,
      'egressNatRules': ?switch (egressNatRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'enableBgp': ?enableBgp,
      'enablePrivateLinkFastPath': ?enablePrivateLinkFastPath,
      'etag': ?etag,
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'gatewayCustomBgpIpAddresses': ?switch (gatewayCustomBgpIpAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GatewayCustomBgpIpAddressIpConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ingressBytesTransferred': ?ingressBytesTransferred,
      'ingressNatRules': ?switch (ingressNatRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ipsecPolicies': ?switch (ipsecPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IpsecPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'localNetworkGateway2': ?localNetworkGateway2?.toMap(),
      'location': ?location,
      'name': ?name,
      'peer': ?peer?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'tags': ?tags,
      'trafficSelectorPolicies': ?switch (trafficSelectorPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrafficSelectorPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tunnelConnectionStatus': ?switch (tunnelConnectionStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TunnelConnectionHealthResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'virtualNetworkGateway1': ?virtualNetworkGateway1?.toMap(),
      'virtualNetworkGateway2': ?virtualNetworkGateway2?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptional(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionMode: pulumi.decodeOptional(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      connectionProtocol: pulumi.decodeOptional(
        map['connectionProtocol'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeOptional(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeOptional(
        map['connectionType'],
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
      egressNatRules: pulumi.decodeOptional(
        map['egressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      enableBgp: pulumi.decodeOptional(map['enableBgp'], pulumi.decodeBool),
      enablePrivateLinkFastPath: pulumi.decodeOptional(
        map['enablePrivateLinkFastPath'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteGatewayBypass: pulumi.decodeOptional(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      gatewayCustomBgpIpAddresses: pulumi.decodeOptional(
        map['gatewayCustomBgpIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayCustomBgpIpAddressIpConfigurationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressBytesTransferred: pulumi.decodeOptional(
        map['ingressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      ingressNatRules: pulumi.decodeOptional(
        map['ingressNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      ipsecPolicies: pulumi.decodeOptional(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      localNetworkGateway2: pulumi.decodeNullableObject(
        map['localNetworkGateway2'],
        LocalNetworkGatewayResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peer: pulumi.decodeNullableObject(
        map['peer'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
          TrafficSelectorPolicyResponse.fromMap,
        ),
      ),
      tunnelConnectionStatus: pulumi.decodeOptional(
        map['tunnelConnectionStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          TunnelConnectionHealthResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useLocalAzureIpAddress: pulumi.decodeOptional(
        map['useLocalAzureIpAddress'],
        pulumi.decodeBool,
      ),
      usePolicyBasedTrafficSelectors: pulumi.decodeOptional(
        map['usePolicyBasedTrafficSelectors'],
        pulumi.decodeBool,
      ),
      virtualNetworkGateway1: pulumi.decodeNullableObject(
        map['virtualNetworkGateway1'],
        VirtualNetworkGatewayResponse.fromMap,
      ),
      virtualNetworkGateway2: pulumi.decodeNullableObject(
        map['virtualNetworkGateway2'],
        VirtualNetworkGatewayResponse.fromMap,
      ),
    );
  }
}
