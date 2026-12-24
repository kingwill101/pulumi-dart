// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_gateway_connection_routing.dart';
import 'vpn_gateway_connection_traffic_selector_policy.dart';
import 'vpn_gateway_connection_vpn_link.dart';

/// {@template pulumi_network_vpn_gateway_connection_vpn_gateway_connection_args_doc}
/// The set of arguments for VpnGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_gateway_connection_vpn_gateway_connection_args_doc}
class const VpnGatewayConnectionArgs({
  /// Whether Internet Security is enabled for this VPN Connection. Defaults to `false`.
  final pulumi.Input<bool?>? internetSecurityEnabled,

  /// The name which should be used for this VPN Gateway Connection. Changing this forces a new VPN Gateway Connection to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the remote VPN Site, which will connect to the VPN Gateway. Changing this forces a new VPN Gateway Connection to be created.
  required final pulumi.Input<String> remoteVpnSiteId,

  /// A `routing` block as defined below. If this is not specified, there will be a default route table created implicitly.
  final pulumi.Input<VpnGatewayConnectionRouting?>? routing,

  /// One or more `trafficSelectorPolicy` blocks as defined below.
  final pulumi.Input<List<VpnGatewayConnectionTrafficSelectorPolicy>?>?
  trafficSelectorPolicies,

  /// The ID of the VPN Gateway that this VPN Gateway Connection belongs to. Changing this forces a new VPN Gateway Connection to be created.
  required final pulumi.Input<String> vpnGatewayId,

  /// One or more `vpnLink` blocks as defined below.
  required final pulumi.Input<List<VpnGatewayConnectionVpnLink>> vpnLinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetSecurityEnabled': ?internetSecurityEnabled,
      'name': ?name,
      'remoteVpnSiteId': remoteVpnSiteId,
      'routing':
          ?pulumi.Input.mapOptionalInputValue<
            VpnGatewayConnectionRouting,
            Map<String, dynamic>
          >(routing, (value) => value.toMap()),
      'trafficSelectorPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnGatewayConnectionTrafficSelectorPolicy>,
            List<Map<String, dynamic>>
          >(
            trafficSelectorPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  VpnGatewayConnectionTrafficSelectorPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnGatewayId': vpnGatewayId,
      'vpnLinks':
          pulumi.Input.mapInputValue<
            List<VpnGatewayConnectionVpnLink>,
            List<Map<String, dynamic>>
          >(
            vpnLinks,
            (value) =>
                pulumi.Input.encodeList<
                  VpnGatewayConnectionVpnLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetSecurityEnabled: pulumi.decodeOptionalInput(
        map['internetSecurityEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteVpnSiteId: pulumi.decodeInput(
        map['remoteVpnSiteId'],
        pulumi.decodeString,
      ),
      routing: pulumi.decodeOptionalObjectInput(
        map['routing'],
        VpnGatewayConnectionRouting.fromMap,
      ),
      trafficSelectorPolicies: pulumi.decodeOptionalInput(
        map['trafficSelectorPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnGatewayConnectionTrafficSelectorPolicy.fromMap,
        ),
      ),
      vpnGatewayId: pulumi.decodeInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
      vpnLinks: pulumi.decodeInput(
        map['vpnLinks'],
        (value) =>
            pulumi.decodeObjectList(value, VpnGatewayConnectionVpnLink.fromMap),
      ),
    );
  }
}
