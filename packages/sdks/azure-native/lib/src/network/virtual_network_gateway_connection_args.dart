// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_custom_bgp_ip_address_ip_configuration.dart';
import 'ipsec_policy.dart';
import 'local_network_gateway.dart';
import 'sub_resource.dart';
import 'traffic_selector_policy.dart';
import 'virtual_network_gateway.dart';

/// {@template pulumi_network_virtual_network_gateway_connection_args_doc}
/// The set of arguments for VirtualNetworkGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_gateway_connection_args_doc}
class const VirtualNetworkGatewayConnectionArgs({
  /// The authorizationKey.
  final pulumi.Input<String?>? authorizationKey,

  /// The connection mode for this connection.
  final pulumi.Input<dynamic>? connectionMode,

  /// Connection protocol used for this connection.
  final pulumi.Input<dynamic>? connectionProtocol,

  /// Gateway connection type.
  required final pulumi.Input<dynamic> connectionType,

  /// The dead peer detection timeout of this connection in seconds.
  final pulumi.Input<int?>? dpdTimeoutSeconds,

  /// List of egress NatRules.
  final pulumi.Input<List<SubResource>?>? egressNatRules,

  /// EnableBgp flag.
  final pulumi.Input<bool?>? enableBgp,

  /// Bypass the ExpressRoute gateway when accessing private-links. ExpressRoute FastPath (expressRouteGatewayBypass) must be enabled.
  final pulumi.Input<bool?>? enablePrivateLinkFastPath,

  /// Bypass ExpressRoute Gateway for data forwarding.
  final pulumi.Input<bool?>? expressRouteGatewayBypass,

  /// GatewayCustomBgpIpAddresses to be used for virtual network gateway Connection.
  final pulumi.Input<List<GatewayCustomBgpIpAddressIpConfiguration>?>?
  gatewayCustomBgpIpAddresses,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// List of ingress NatRules.
  final pulumi.Input<List<SubResource>?>? ingressNatRules,

  /// The IPSec Policies to be considered by this connection.
  final pulumi.Input<List<IpsecPolicy>?>? ipsecPolicies,

  /// The reference to local network gateway resource.
  final pulumi.Input<LocalNetworkGateway?>? localNetworkGateway2,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The reference to peerings resource.
  final pulumi.Input<SubResource?>? peer,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The routing weight.
  final pulumi.Input<int?>? routingWeight,

  /// The IPSec shared key.
  final pulumi.Input<String?>? sharedKey,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Traffic Selector Policies to be considered by this connection.
  final pulumi.Input<List<TrafficSelectorPolicy>?>? trafficSelectorPolicies,

  /// Use private local Azure IP for the connection.
  final pulumi.Input<bool?>? useLocalAzureIpAddress,

  /// Enable policy-based traffic selectors.
  final pulumi.Input<bool?>? usePolicyBasedTrafficSelectors,

  /// The reference to virtual network gateway resource.
  required final pulumi.Input<VirtualNetworkGateway> virtualNetworkGateway1,

  /// The reference to virtual network gateway resource.
  final pulumi.Input<VirtualNetworkGateway?>? virtualNetworkGateway2,

  /// The name of the virtual network gateway connection.
  final pulumi.Input<String?>? virtualNetworkGatewayConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'connectionMode': ?connectionMode,
      'connectionProtocol': ?connectionProtocol,
      'connectionType': connectionType,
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
      'enablePrivateLinkFastPath': ?enablePrivateLinkFastPath,
      'expressRouteGatewayBypass': ?expressRouteGatewayBypass,
      'gatewayCustomBgpIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayCustomBgpIpAddressIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            gatewayCustomBgpIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayCustomBgpIpAddressIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'localNetworkGateway2':
          ?pulumi.Input.mapOptionalInputValue<
            LocalNetworkGateway,
            Map<String, dynamic>
          >(localNetworkGateway2, (value) => value.toMap()),
      'location': ?location,
      'peer':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(peer, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'routingWeight': ?routingWeight,
      'sharedKey': ?sharedKey,
      'tags': ?tags,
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
      'virtualNetworkGateway1':
          pulumi.Input.mapInputValue<
            VirtualNetworkGateway,
            Map<String, dynamic>
          >(virtualNetworkGateway1, (value) => value.toMap()),
      'virtualNetworkGateway2':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGateway,
            Map<String, dynamic>
          >(virtualNetworkGateway2, (value) => value.toMap()),
      'virtualNetworkGatewayConnectionName':
          ?virtualNetworkGatewayConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        (value) => value,
      ),
      connectionProtocol: pulumi.decodeOptionalInput(
        map['connectionProtocol'],
        (value) => value,
      ),
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        (value) => value,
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
      enablePrivateLinkFastPath: pulumi.decodeOptionalInput(
        map['enablePrivateLinkFastPath'],
        pulumi.decodeBool,
      ),
      expressRouteGatewayBypass: pulumi.decodeOptionalInput(
        map['expressRouteGatewayBypass'],
        pulumi.decodeBool,
      ),
      gatewayCustomBgpIpAddresses: pulumi.decodeOptionalInput(
        map['gatewayCustomBgpIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayCustomBgpIpAddressIpConfiguration.fromMap,
        ),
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
      localNetworkGateway2: pulumi.decodeOptionalObjectInput(
        map['localNetworkGateway2'],
        LocalNetworkGateway.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      peer: pulumi.decodeOptionalObjectInput(map['peer'], SubResource.fromMap),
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
      virtualNetworkGateway1: pulumi.decodeObjectInput(
        map['virtualNetworkGateway1'],
        VirtualNetworkGateway.fromMap,
      ),
      virtualNetworkGateway2: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkGateway2'],
        VirtualNetworkGateway.fromMap,
      ),
      virtualNetworkGatewayConnectionName: pulumi.decodeOptionalInput(
        map['virtualNetworkGatewayConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
