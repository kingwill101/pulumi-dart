// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_network_gateway_bgp_setting.dart';

/// Result data returned by getLocalNetworkGateway.
class const GetLocalNetworkGatewayResult({
  /// The list of string CIDRs representing the address spaces the gateway exposes.
  final List<String>? addressSpaces,

  /// A `bgpSettings` block as defined below containing the Local Network Gateway's BGP speaker settings.
  final List<GetLocalNetworkGatewayBgpSetting>? bgpSettings,

  /// The gateway IP address the Local Network Gateway uses.
  final String? gatewayAddress,

  /// The gateway FQDN the Local Network Gateway uses.
  final String? gatewayFqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Local Network Gateway exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Local Network Gateway.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpaces': ?addressSpaces,
      'bgpSettings': ?switch (bgpSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLocalNetworkGatewayBgpSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gatewayAddress': ?gatewayAddress,
      'gatewayFqdn': ?gatewayFqdn,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpaces: pulumi.decodeOptional(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bgpSettings: pulumi.decodeOptional(
        map['bgpSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLocalNetworkGatewayBgpSetting.fromMap,
        ),
      ),
      gatewayAddress: pulumi.decodeOptional(
        map['gatewayAddress'],
        pulumi.decodeString,
      ),
      gatewayFqdn: pulumi.decodeOptional(
        map['gatewayFqdn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
