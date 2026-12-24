// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_site_link.dart';
import 'vpn_site_o365_policy.dart';

/// {@template pulumi_network_vpn_site_vpn_site_args_doc}
/// The set of arguments for VpnSite.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_site_vpn_site_args_doc}
class const VpnSiteArgs({
  /// Specifies a list of IP address CIDRs that are located on your on-premises site. Traffic destined for these address spaces is routed to your local site.
  ///
  /// &gt; **Note:** The `addressCidrs` has to be set when the `link.bgp` isn't specified.
  final pulumi.Input<List<String>?>? addressCidrs,

  /// The model of the VPN device.
  final pulumi.Input<String?>? deviceModel,

  /// The name of the VPN device vendor.
  final pulumi.Input<String?>? deviceVendor,

  /// One or more `link` blocks as defined below.
  final pulumi.Input<List<VpnSiteLink>?>? links,

  /// The Azure Region where the VPN Site should exist. Changing this forces a new VPN Site to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this VPN Site. Changing this forces a new VPN Site to be created.
  final pulumi.Input<String?>? name,

  /// An `o365Policy` block as defined below.
  final pulumi.Input<VpnSiteO365Policy?>? o365Policy,

  /// The name of the Resource Group where the VPN Site should exist. Changing this forces a new VPN Site to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the VPN Site.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Wan where this VPN site resides in. Changing this forces a new VPN Site to be created.
  required final pulumi.Input<String> virtualWanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressCidrs': ?addressCidrs,
      'deviceModel': ?deviceModel,
      'deviceVendor': ?deviceVendor,
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnSiteLink>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<VpnSiteLink, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'name': ?name,
      'o365Policy':
          ?pulumi.Input.mapOptionalInputValue<
            VpnSiteO365Policy,
            Map<String, dynamic>
          >(o365Policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualWanId': virtualWanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressCidrs: pulumi.decodeOptionalInput(
        map['addressCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deviceModel: pulumi.decodeOptionalInput(
        map['deviceModel'],
        pulumi.decodeString,
      ),
      deviceVendor: pulumi.decodeOptionalInput(
        map['deviceVendor'],
        pulumi.decodeString,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, VpnSiteLink.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      o365Policy: pulumi.decodeOptionalObjectInput(
        map['o365Policy'],
        VpnSiteO365Policy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualWanId: pulumi.decodeInput(
        map['virtualWanId'],
        pulumi.decodeString,
      ),
    );
  }
}
