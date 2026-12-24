// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualWan.
class const GetVirtualWanResult({
  /// Is branch to branch traffic is allowed?
  final bool? allowBranchToBranchTraffic,

  /// Is VPN Encryption disabled?
  final bool? disableVpnEncryption,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Virtual Wan exists.
  final String? location,
  final String? name,

  /// The Office365 Local Breakout Category.
  final String? office365LocalBreakoutCategory,
  final String? resourceGroupName,

  /// Type of Virtual Wan (Basic or Standard).
  final String? sku,

  /// A mapping of tags assigned to the Virtual Wan.
  final Map<String, String>? tags,

  /// A list of Virtual Hubs IDs attached to this Virtual WAN.
  final List<String>? virtualHubIds,

  /// A list of VPN Site IDs attached to this Virtual WAN.
  final List<String>? vpnSiteIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'disableVpnEncryption': ?disableVpnEncryption,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'office365LocalBreakoutCategory': ?office365LocalBreakoutCategory,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
      'virtualHubIds': ?virtualHubIds,
      'vpnSiteIds': ?vpnSiteIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowBranchToBranchTraffic: pulumi.decodeOptional(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      disableVpnEncryption: pulumi.decodeOptional(
        map['disableVpnEncryption'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      office365LocalBreakoutCategory: pulumi.decodeOptional(
        map['office365LocalBreakoutCategory'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubIds: pulumi.decodeOptional(
        map['virtualHubIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnSiteIds: pulumi.decodeOptional(
        map['vpnSiteIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
