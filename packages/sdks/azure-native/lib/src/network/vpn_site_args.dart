// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'bgp_settings.dart';
import 'device_properties.dart';
import 'o365_policy_properties.dart';
import 'sub_resource.dart';
import 'vpn_site_link.dart';

/// {@template pulumi_network_vpn_site_args_doc}
/// The set of arguments for VpnSite.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_site_args_doc}
class const VpnSiteArgs({
  /// The AddressSpace that contains an array of IP address ranges.
  final pulumi.Input<AddressSpace?>? addressSpace,

  /// The set of bgp properties.
  final pulumi.Input<BgpSettings?>? bgpProperties,

  /// The device properties.
  final pulumi.Input<DeviceProperties?>? deviceProperties,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The ip-address for the vpn-site.
  final pulumi.Input<String?>? ipAddress,

  /// IsSecuritySite flag.
  final pulumi.Input<bool?>? isSecuritySite,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Office365 Policy.
  final pulumi.Input<O365PolicyProperties?>? o365Policy,

  /// The resource group name of the VpnSite.
  required final pulumi.Input<String> resourceGroupName,

  /// The key for vpn-site that can be used for connections.
  final pulumi.Input<String?>? siteKey,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VirtualWAN to which the vpnSite belongs.
  final pulumi.Input<SubResource?>? virtualWan,

  /// List of all vpn site links.
  final pulumi.Input<List<VpnSiteLink>?>? vpnSiteLinks,

  /// The name of the VpnSite being created or updated.
  final pulumi.Input<String?>? vpnSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(addressSpace, (value) => value.toMap()),
      'bgpProperties':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettings,
            Map<String, dynamic>
          >(bgpProperties, (value) => value.toMap()),
      'deviceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceProperties,
            Map<String, dynamic>
          >(deviceProperties, (value) => value.toMap()),
      'id': ?id,
      'ipAddress': ?ipAddress,
      'isSecuritySite': ?isSecuritySite,
      'location': ?location,
      'o365Policy':
          ?pulumi.Input.mapOptionalInputValue<
            O365PolicyProperties,
            Map<String, dynamic>
          >(o365Policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteKey': ?siteKey,
      'tags': ?tags,
      'virtualWan':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualWan, (value) => value.toMap()),
      'vpnSiteLinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnSiteLink>,
            List<Map<String, dynamic>>
          >(
            vpnSiteLinks,
            (value) =>
                pulumi.Input.encodeList<VpnSiteLink, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpnSiteName': ?vpnSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalObjectInput(
        map['addressSpace'],
        AddressSpace.fromMap,
      ),
      bgpProperties: pulumi.decodeOptionalObjectInput(
        map['bgpProperties'],
        BgpSettings.fromMap,
      ),
      deviceProperties: pulumi.decodeOptionalObjectInput(
        map['deviceProperties'],
        DeviceProperties.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      isSecuritySite: pulumi.decodeOptionalInput(
        map['isSecuritySite'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      o365Policy: pulumi.decodeOptionalObjectInput(
        map['o365Policy'],
        O365PolicyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteKey: pulumi.decodeOptionalInput(map['siteKey'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualWan: pulumi.decodeOptionalObjectInput(
        map['virtualWan'],
        SubResource.fromMap,
      ),
      vpnSiteLinks: pulumi.decodeOptionalInput(
        map['vpnSiteLinks'],
        (value) => pulumi.decodeObjectList(value, VpnSiteLink.fromMap),
      ),
      vpnSiteName: pulumi.decodeOptionalInput(
        map['vpnSiteName'],
        pulumi.decodeString,
      ),
    );
  }
}
