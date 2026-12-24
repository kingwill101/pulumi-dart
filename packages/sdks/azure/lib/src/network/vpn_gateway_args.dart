// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_gateway_bgp_settings.dart';

/// {@template pulumi_network_vpn_gateway_vpn_gateway_args_doc}
/// The set of arguments for VpnGateway.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_gateway_vpn_gateway_args_doc}
class const VpnGatewayArgs({
  /// Is BGP route translation for NAT on this VPN Gateway enabled? Defaults to `false`.
  final pulumi.Input<bool?>? bgpRouteTranslationForNatEnabled,

  /// A `bgpSettings` block as defined below.
  final pulumi.Input<VpnGatewayBgpSettings?>? bgpSettings,

  /// The Azure location where this VPN Gateway should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Name which should be used for this VPN Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Name of the Resource Group in which this VPN Gateway should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure routing preference lets you to choose how your traffic routes between Azure and the internet. You can choose to route traffic either via the Microsoft network (default value, `Microsoft Network`), or via the ISP network (public internet, set to `Internet`). More context of the configuration can be found in the [Microsoft Docs](https://docs.microsoft.com/azure/virtual-wan/virtual-wan-site-to-site-portal#gateway) to create a VPN Gateway. Defaults to `Microsoft Network`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? routingPreference,

  /// The Scale Unit for this VPN Gateway. Defaults to `1`.
  final pulumi.Input<int?>? scaleUnit,

  /// A mapping of tags to assign to the VPN Gateway.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Hub within which this VPN Gateway should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpRouteTranslationForNatEnabled': ?bgpRouteTranslationForNatEnabled,
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VpnGatewayBgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routingPreference': ?routingPreference,
      'scaleUnit': ?scaleUnit,
      'tags': ?tags,
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpRouteTranslationForNatEnabled: pulumi.decodeOptionalInput(
        map['bgpRouteTranslationForNatEnabled'],
        pulumi.decodeBool,
      ),
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        VpnGatewayBgpSettings.fromMap,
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
      routingPreference: pulumi.decodeOptionalInput(
        map['routingPreference'],
        pulumi.decodeString,
      ),
      scaleUnit: pulumi.decodeOptionalInput(map['scaleUnit'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
