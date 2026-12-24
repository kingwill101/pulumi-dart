// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_network_gateway_bgp_setting.dart';
import 'get_virtual_network_gateway_custom_route.dart';
import 'get_virtual_network_gateway_ip_configuration.dart';
import 'get_virtual_network_gateway_vpn_client_configuration.dart';

/// Result data returned by getVirtualNetworkGateway.
class const GetVirtualNetworkGatewayResult({
  /// Is this an Active-Active Gateway?
  final bool? activeActive,

  /// Will BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway.
  final bool? bgpEnabled,
  final List<GetVirtualNetworkGatewayBgpSetting>? bgpSettings,
  final List<GetVirtualNetworkGatewayCustomRoute>? customRoutes,

  /// The ID of the local network gateway
  /// through which outbound Internet traffic from the virtual network in which the
  /// gateway is created will be routed (*forced tunneling*). Refer to the
  /// [Azure documentation on forced tunneling](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-forced-tunneling-rm).
  final String? defaultLocalNetworkGatewayId,
  final bool? enableBgp,

  /// The Generation of the Virtual Network Gateway.
  final String? generation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or two `ipConfiguration` blocks documented below.
  final List<GetVirtualNetworkGatewayIpConfiguration>? ipConfigurations,

  /// The location/region where the Virtual Network Gateway is located.
  final String? location,

  /// The user-defined name of the root certificate.
  final String? name,

  /// Whether a private IP will be used for this gateway for connections.
  final bool? privateIpAddressEnabled,
  final String? resourceGroupName,

  /// Configuration of the size and capacity of the Virtual Network Gateway.
  final String? sku,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The type of the Virtual Network Gateway.
  final String? type,

  /// A `vpnClientConfiguration` block which is documented below.
  final List<GetVirtualNetworkGatewayVpnClientConfiguration>?
  vpnClientConfigurations,

  /// The routing type of the Virtual Network Gateway.
  final String? vpnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeActive': ?activeActive,
      'bgpEnabled': ?bgpEnabled,
      'bgpSettings': ?switch (bgpSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkGatewayBgpSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customRoutes': ?switch (customRoutes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkGatewayCustomRoute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultLocalNetworkGatewayId': ?defaultLocalNetworkGatewayId,
      'enableBgp': ?enableBgp,
      'generation': ?generation,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkGatewayIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'privateIpAddressEnabled': ?privateIpAddressEnabled,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
      'type': ?type,
      'vpnClientConfigurations': ?switch (vpnClientConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualNetworkGatewayVpnClientConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vpnType': ?vpnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeActive: pulumi.decodeOptional(
        map['activeActive'],
        pulumi.decodeBool,
      ),
      bgpEnabled: pulumi.decodeOptional(map['bgpEnabled'], pulumi.decodeBool),
      bgpSettings: pulumi.decodeOptional(
        map['bgpSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayBgpSetting.fromMap,
        ),
      ),
      customRoutes: pulumi.decodeOptional(
        map['customRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayCustomRoute.fromMap,
        ),
      ),
      defaultLocalNetworkGatewayId: pulumi.decodeOptional(
        map['defaultLocalNetworkGatewayId'],
        pulumi.decodeString,
      ),
      enableBgp: pulumi.decodeOptional(map['enableBgp'], pulumi.decodeBool),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayIpConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateIpAddressEnabled: pulumi.decodeOptional(
        map['privateIpAddressEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vpnClientConfigurations: pulumi.decodeOptional(
        map['vpnClientConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayVpnClientConfiguration.fromMap,
        ),
      ),
      vpnType: pulumi.decodeOptional(map['vpnType'], pulumi.decodeString),
    );
  }
}
