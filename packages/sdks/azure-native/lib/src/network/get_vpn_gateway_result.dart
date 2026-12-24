// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_settings_response.dart';
import 'sub_resource_response.dart';
import 'vpn_connection_response.dart';
import 'vpn_gateway_ip_configuration_response.dart';
import 'vpn_gateway_nat_rule_response.dart';

/// Result data returned by getVpnGateway.
class const GetVpnGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Local network gateway's BGP speaker settings.
  final BgpSettingsResponse? bgpSettings,

  /// List of all vpn connections to the gateway.
  final List<VpnConnectionResponse>? connections,

  /// Enable BGP routes translation for NAT on this VpnGateway.
  final bool? enableBgpRouteTranslationForNat,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// List of all IPs configured on the gateway.
  final List<VpnGatewayIpConfigurationResponse>? ipConfigurations,

  /// Enable Routing Preference property for the Public IP Interface of the VpnGateway.
  final bool? isRoutingPreferenceInternet,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// List of all the nat Rules associated with the gateway.
  final List<VpnGatewayNatRuleResponse>? natRules,

  /// The provisioning state of the VPN gateway resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The VirtualHub to which the gateway belongs.
  final SubResourceResponse? virtualHub,

  /// The scale unit for this vpn gateway.
  final int? vpnGatewayScaleUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bgpSettings': ?bgpSettings?.toMap(),
      'connections': ?switch (connections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VpnConnectionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'enableBgpRouteTranslationForNat': ?enableBgpRouteTranslationForNat,
      'etag': ?etag,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnGatewayIpConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isRoutingPreferenceInternet': ?isRoutingPreferenceInternet,
      'location': ?location,
      'name': ?name,
      'natRules': ?switch (natRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnGatewayNatRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'virtualHub': ?virtualHub?.toMap(),
      'vpnGatewayScaleUnit': ?vpnGatewayScaleUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpSettings: pulumi.decodeNullableObject(
        map['bgpSettings'],
        BgpSettingsResponse.fromMap,
      ),
      connections: pulumi.decodeOptional(
        map['connections'],
        (value) =>
            pulumi.decodeObjectList(value, VpnConnectionResponse.fromMap),
      ),
      enableBgpRouteTranslationForNat: pulumi.decodeOptional(
        map['enableBgpRouteTranslationForNat'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnGatewayIpConfigurationResponse.fromMap,
        ),
      ),
      isRoutingPreferenceInternet: pulumi.decodeOptional(
        map['isRoutingPreferenceInternet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natRules: pulumi.decodeOptional(
        map['natRules'],
        (value) =>
            pulumi.decodeObjectList(value, VpnGatewayNatRuleResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        SubResourceResponse.fromMap,
      ),
      vpnGatewayScaleUnit: pulumi.decodeOptional(
        map['vpnGatewayScaleUnit'],
        pulumi.decodeInt,
      ),
    );
  }
}
