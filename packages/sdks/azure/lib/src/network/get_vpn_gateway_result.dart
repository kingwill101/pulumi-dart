// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_gateway_bgp_setting.dart';
import 'get_vpn_gateway_ip_configuration.dart';

/// Result data returned by getVpnGateway.
class const GetVpnGatewayResult({
  /// A `bgpSettings` block as defined below.
  final List<GetVpnGatewayBgpSetting>? bgpSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `ipConfiguration` block as defined below.
  final List<GetVpnGatewayIpConfiguration>? ipConfigurations,

  /// The Azure location where the VPN Gateway exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The Scale Unit of this VPN Gateway.
  final int? scaleUnit,

  /// A mapping of tags assigned to the VPN Gateway.
  final Map<String, String>? tags,

  /// The ID of the Virtual Hub within which this VPN Gateway has been created.
  final String? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSettings': ?switch (bgpSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnGatewayBgpSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnGatewayIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'scaleUnit': ?scaleUnit,
      'tags': ?tags,
      'virtualHubId': ?virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpSettings: pulumi.decodeOptional(
        map['bgpSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpnGatewayBgpSetting.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnGatewayIpConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleUnit: pulumi.decodeOptional(map['scaleUnit'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubId: pulumi.decodeOptional(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
