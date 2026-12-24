// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'point_to_point_vpn_gateway_connection_configuration.dart';

/// {@template pulumi_network_point_to_point_vpn_gateway_point_to_point_vpn_gateway_args_doc}
/// The set of arguments for PointToPointVpnGateway.
/// {@endtemplate}
/// {@macro pulumi_network_point_to_point_vpn_gateway_point_to_point_vpn_gateway_args_doc}
class const PointToPointVpnGatewayArgs({
  /// A `connectionConfiguration` block as defined below.
  required final pulumi.Input<
    List<PointToPointVpnGatewayConnectionConfiguration>
  >
  connectionConfigurations,

  /// A list of IP Addresses of DNS Servers for the Point-to-Site VPN Gateway.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Point-to-Site VPN Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Point-to-Site VPN Gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Is the Routing Preference for the Public IP Interface of the VPN Gateway enabled? Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? routingPreferenceInternetEnabled,

  /// The [Scale Unit](https://docs.microsoft.com/azure/virtual-wan/virtual-wan-faq#what-is-a-virtual-wan-gateway-scale-unit) for this Point-to-Site VPN Gateway.
  required final pulumi.Input<int> scaleUnit,

  /// A mapping of tags to assign to the Point-to-Site VPN Gateway.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Hub where this Point-to-Site VPN Gateway should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualHubId,

  /// The ID of the VPN Server Configuration which this Point-to-Site VPN Gateway should use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vpnServerConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionConfigurations':
          pulumi.Input.mapInputValue<
            List<PointToPointVpnGatewayConnectionConfiguration>,
            List<Map<String, dynamic>>
          >(
            connectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PointToPointVpnGatewayConnectionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsServers': ?dnsServers,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routingPreferenceInternetEnabled': ?routingPreferenceInternetEnabled,
      'scaleUnit': scaleUnit,
      'tags': ?tags,
      'virtualHubId': virtualHubId,
      'vpnServerConfigurationId': vpnServerConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionConfigurations: pulumi.decodeInput(
        map['connectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PointToPointVpnGatewayConnectionConfiguration.fromMap,
        ),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingPreferenceInternetEnabled: pulumi.decodeOptionalInput(
        map['routingPreferenceInternetEnabled'],
        pulumi.decodeBool,
      ),
      scaleUnit: pulumi.decodeInput(map['scaleUnit'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
      vpnServerConfigurationId: pulumi.decodeInput(
        map['vpnServerConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
