// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'bgp_settings_response.dart';

/// Result data returned by getLocalNetworkGateway.
class const GetLocalNetworkGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Local network gateway's BGP speaker settings.
  final BgpSettingsResponse? bgpSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// FQDN of local network gateway.
  final String? fqdn,

  /// IP address of local network gateway.
  final String? gatewayIpAddress,

  /// Resource ID.
  final String? id,

  /// Local network site address space.
  final AddressSpaceResponse? localNetworkAddressSpace,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the local network gateway resource.
  final String? provisioningState,

  /// The resource GUID property of the local network gateway resource.
  final String? resourceGuid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bgpSettings': ?bgpSettings?.toMap(),
      'etag': ?etag,
      'fqdn': ?fqdn,
      'gatewayIpAddress': ?gatewayIpAddress,
      'id': ?id,
      'localNetworkAddressSpace': ?localNetworkAddressSpace?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'type': ?type,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      gatewayIpAddress: pulumi.decodeOptional(
        map['gatewayIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localNetworkAddressSpace: pulumi.decodeNullableObject(
        map['localNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
