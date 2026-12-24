// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'bgp_settings_response.dart';
import 'device_properties_response.dart';
import 'o365_policy_properties_response.dart';
import 'sub_resource_response.dart';
import 'vpn_site_link_response.dart';

/// Result data returned by getVpnSite.
class const GetVpnSiteResult({
  /// The AddressSpace that contains an array of IP address ranges.
  final AddressSpaceResponse? addressSpace,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The set of bgp properties.
  final BgpSettingsResponse? bgpProperties,

  /// The device properties.
  final DevicePropertiesResponse? deviceProperties,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The ip-address for the vpn-site.
  final String? ipAddress,

  /// IsSecuritySite flag.
  final bool? isSecuritySite,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Office365 Policy.
  final O365PolicyPropertiesResponse? o365Policy,

  /// The provisioning state of the VPN site resource.
  final String? provisioningState,

  /// The key for vpn-site that can be used for connections.
  final String? siteKey,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The VirtualWAN to which the vpnSite belongs.
  final SubResourceResponse? virtualWan,

  /// List of all vpn site links.
  final List<VpnSiteLinkResponse>? vpnSiteLinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'bgpProperties': ?bgpProperties?.toMap(),
      'deviceProperties': ?deviceProperties?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'isSecuritySite': ?isSecuritySite,
      'location': ?location,
      'name': ?name,
      'o365Policy': ?o365Policy?.toMap(),
      'provisioningState': ?provisioningState,
      'siteKey': ?siteKey,
      'tags': ?tags,
      'type': ?type,
      'virtualWan': ?virtualWan?.toMap(),
      'vpnSiteLinks': ?switch (vpnSiteLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VpnSiteLinkResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeNullableObject(
        map['addressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpProperties: pulumi.decodeNullableObject(
        map['bgpProperties'],
        BgpSettingsResponse.fromMap,
      ),
      deviceProperties: pulumi.decodeNullableObject(
        map['deviceProperties'],
        DevicePropertiesResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      isSecuritySite: pulumi.decodeOptional(
        map['isSecuritySite'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      o365Policy: pulumi.decodeNullableObject(
        map['o365Policy'],
        O365PolicyPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      siteKey: pulumi.decodeOptional(map['siteKey'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualWan: pulumi.decodeNullableObject(
        map['virtualWan'],
        SubResourceResponse.fromMap,
      ),
      vpnSiteLinks: pulumi.decodeOptional(
        map['vpnSiteLinks'],
        (value) => pulumi.decodeObjectList(value, VpnSiteLinkResponse.fromMap),
      ),
    );
  }
}
