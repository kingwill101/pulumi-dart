// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipsec_policy.dart';
import 'routing_configuration.dart';
import 'sub_resource.dart';
import 'traffic_selector_policy.dart';
import 'vpn_site_link_connection.dart';

/// {@template pulumi_network_vpn_connection_args_doc}
/// The set of arguments for VpnConnection.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_connection_args_doc}
class const VpnConnectionArgs({
  /// Expected bandwidth in MBPS.
  final pulumi.Input<int?>? connectionBandwidth,

  /// The name of the connection.
  final pulumi.Input<String?>? connectionName,

  /// DPD timeout in seconds for vpn connection.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableBgp,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableRateLimiting,

  /// The name of the gateway.
  required final pulumi.Input<String> gatewayName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The IPSec Policies to be considered by this connection.
  final pulumi.Input<List<IpsecPolicy>?>? ipsecPolicies,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Id of the connected vpn site.
  final pulumi.Input<SubResource?>? remoteVpnSite,

  /// The resource group name of the VpnGateway.
  required final pulumi.Input<String> resourceGroupName,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,

  /// Routing weight for vpn connection.
  final pulumi.Input<int?>? routingWeight,

  /// SharedKey for the vpn connection.
  final pulumi.Input<String?>? sharedKey,

  /// The Traffic Selector Policies to be considered by this connection.
  final pulumi.Input<List<TrafficSelectorPolicy>?>? trafficSelectorPolicies,

  /// Use local azure ip to initiate connection.
  final pulumi.Input<bool?>? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// Connection protocol used for this connection.
  final pulumi.Input<dynamic>? vpnConnectionProtocolType,

  /// List of all vpn site link connections to the gateway.
  final pulumi.Input<List<VpnSiteLinkConnection>?>? vpnLinkConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionBandwidth': ?connectionBandwidth,
      'connectionName': ?connectionName,
      'dpdTimeoutSeconds': ?dpdTimeoutSeconds,
      'enableBgp': ?enableBgp,
      'enableInternetSecurity': ?enableInternetSecurity,
      'enableRateLimiting': ?enableRateLimiting,
      'gatewayName': gatewayName,
      'id': ?id,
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
      'remoteVpnSite':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(remoteVpnSite, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'trafficSelectorPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficSelectorPolicy>,
            List<Map<String, dynamic>>
          >(
            trafficSelectorPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficSelectorPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'useLocalAzureIpAddress': ?useLocalAzureIpAddress,
      'usePolicyBasedTrafficSelectors': ?usePolicyBasedTrafficSelectors,
      'vpnConnectionProtocolType': ?vpnConnectionProtocolType,
      'vpnLinkConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnSiteLinkConnection>,
            List<Map<String, dynamic>>
          >(
            vpnLinkConnections,
            (value) =>
                pulumi.Input.encodeList<
                  VpnSiteLinkConnection,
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
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      dpdTimeoutSeconds: pulumi.decodeOptionalInput(
        map['dpdTimeoutSeconds'],
        pulumi.decodeInt,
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
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipsecPolicies: pulumi.decodeOptionalInput(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicy.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteVpnSite: pulumi.decodeOptionalObjectInput(
        map['remoteVpnSite'],
        SubResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, TrafficSelectorPolicy.fromMap),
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
      vpnLinkConnections: pulumi.decodeOptionalInput(
        map['vpnLinkConnections'],
        (value) =>
            pulumi.decodeObjectList(value, VpnSiteLinkConnection.fromMap),
      ),
    );
  }
}
