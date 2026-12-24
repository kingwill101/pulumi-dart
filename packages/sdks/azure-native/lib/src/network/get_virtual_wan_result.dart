// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Result data returned by getVirtualWan.
class const GetVirtualWanResult({
  /// True if branch to branch traffic is allowed.
  final bool? allowBranchToBranchTraffic,

  /// True if Vnet to Vnet traffic is allowed.
  final bool? allowVnetToVnetTraffic,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Vpn encryption to be disabled or not.
  final bool? disableVpnEncryption,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The office local breakout category.
  final String? office365LocalBreakoutCategory,

  /// The provisioning state of the virtual WAN resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// List of VirtualHubs in the VirtualWAN.
  final List<SubResourceResponse>? virtualHubs,

  /// List of VpnSites in the VirtualWAN.
  final List<SubResourceResponse>? vpnSites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'allowVnetToVnetTraffic': ?allowVnetToVnetTraffic,
      'azureApiVersion': ?azureApiVersion,
      'disableVpnEncryption': ?disableVpnEncryption,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'office365LocalBreakoutCategory': ?office365LocalBreakoutCategory,
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'virtualHubs': ?switch (virtualHubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'vpnSites': ?switch (vpnSites) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowBranchToBranchTraffic: pulumi.decodeOptional(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      allowVnetToVnetTraffic: pulumi.decodeOptional(
        map['allowVnetToVnetTraffic'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disableVpnEncryption: pulumi.decodeOptional(
        map['disableVpnEncryption'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      office365LocalBreakoutCategory: pulumi.decodeOptional(
        map['office365LocalBreakoutCategory'],
        pulumi.decodeString,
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
      virtualHubs: pulumi.decodeOptional(
        map['virtualHubs'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      vpnSites: pulumi.decodeOptional(
        map['vpnSites'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
    );
  }
}
