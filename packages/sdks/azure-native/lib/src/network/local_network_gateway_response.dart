// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'bgp_settings_response.dart';

/// A common class for general resource information.
class const LocalNetworkGatewayResponse({
  /// Local network gateway's BGP speaker settings.
  final pulumi.Input<BgpSettingsResponse?>? bgpSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// FQDN of local network gateway.
  final pulumi.Input<String?>? fqdn,

  /// IP address of local network gateway.
  final pulumi.Input<String?>? gatewayIpAddress,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Local network site address space.
  final pulumi.Input<AddressSpaceResponse?>? localNetworkAddressSpace,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the local network gateway resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the local network gateway resource.
  required final pulumi.Input<String> resourceGuid,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettingsResponse,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'etag': etag,
      'fqdn': ?fqdn,
      'gatewayIpAddress': ?gatewayIpAddress,
      'id': ?id,
      'localNetworkAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(localNetworkAddressSpace, (value) => value.toMap()),
      'location': ?location,
      'name': name,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        BgpSettingsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      gatewayIpAddress: pulumi.decodeOptionalInput(
        map['gatewayIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      localNetworkAddressSpace: pulumi.decodeOptionalObjectInput(
        map['localNetworkAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
