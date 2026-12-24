// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_settings.dart';
import 'sub_resource.dart';
import 'vpn_connection.dart';
import 'vpn_gateway_nat_rule.dart';

/// {@template pulumi_network_vpn_gateway_args_doc}
/// The set of arguments for VpnGateway.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_gateway_args_doc}
class const VpnGatewayArgs({
  /// Local network gateway's BGP speaker settings.
  final pulumi.Input<BgpSettings?>? bgpSettings,

  /// List of all vpn connections to the gateway.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<VpnConnection>?>? connections,

  /// Enable BGP routes translation for NAT on this VpnGateway.
  final pulumi.Input<bool?>? enableBgpRouteTranslationForNat,

  /// The name of the gateway.
  final pulumi.Input<String?>? gatewayName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Enable Routing Preference property for the Public IP Interface of the VpnGateway.
  final pulumi.Input<bool?>? isRoutingPreferenceInternet,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// List of all the nat Rules associated with the gateway.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<VpnGatewayNatRule>?>? natRules,

  /// The resource group name of the VpnGateway.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VirtualHub to which the gateway belongs.
  final pulumi.Input<SubResource?>? virtualHub,

  /// The scale unit for this vpn gateway.
  final pulumi.Input<int?>? vpnGatewayScaleUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<VpnConnection, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enableBgpRouteTranslationForNat': ?enableBgpRouteTranslationForNat,
      'gatewayName': ?gatewayName,
      'id': ?id,
      'isRoutingPreferenceInternet': ?isRoutingPreferenceInternet,
      'location': ?location,
      'natRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnGatewayNatRule>,
            List<Map<String, dynamic>>
          >(
            natRules,
            (value) =>
                pulumi.Input.encodeList<
                  VpnGatewayNatRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
      'vpnGatewayScaleUnit': ?vpnGatewayScaleUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        BgpSettings.fromMap,
      ),
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(value, VpnConnection.fromMap),
      ),
      enableBgpRouteTranslationForNat: pulumi.decodeOptionalInput(
        map['enableBgpRouteTranslationForNat'],
        pulumi.decodeBool,
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isRoutingPreferenceInternet: pulumi.decodeOptionalInput(
        map['isRoutingPreferenceInternet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      natRules: pulumi.decodeOptionalInput(
        map['natRules'],
        (value) => pulumi.decodeObjectList(value, VpnGatewayNatRule.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResource.fromMap,
      ),
      vpnGatewayScaleUnit: pulumi.decodeOptionalInput(
        map['vpnGatewayScaleUnit'],
        pulumi.decodeInt,
      ),
    );
  }
}
