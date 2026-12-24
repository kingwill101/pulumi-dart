// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualHub.
class const GetVirtualHubResult({
  /// The Address Prefix used for this Virtual Hub.
  final String? addressPrefix,

  /// The ID of the default Route Table in the Virtual Hub.
  final String? defaultRouteTableId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Virtual Hub exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Virtual Hub.
  final Map<String, String>? tags,

  /// The Autonomous System Number of the Virtual Hub BGP router.
  final int? virtualRouterAsn,

  /// The IP addresses of the Virtual Hub BGP router.
  final List<String>? virtualRouterIps,

  /// The ID of the Virtual WAN within which the Virtual Hub exists.
  final String? virtualWanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'defaultRouteTableId': ?defaultRouteTableId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterIps': ?virtualRouterIps,
      'virtualWanId': ?virtualWanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      defaultRouteTableId: pulumi.decodeOptional(
        map['defaultRouteTableId'],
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
      virtualRouterAsn: pulumi.decodeOptional(
        map['virtualRouterAsn'],
        pulumi.decodeInt,
      ),
      virtualRouterIps: pulumi.decodeOptional(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualWanId: pulumi.decodeOptional(
        map['virtualWanId'],
        pulumi.decodeString,
      ),
    );
  }
}
