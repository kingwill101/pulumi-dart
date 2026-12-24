// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_hub_connection_routing.dart';

/// Result data returned by getVirtualHubConnection.
class const GetVirtualHubConnectionResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether Internet Security is enabled to secure internet traffic on this connection
  final bool? internetSecurityEnabled,

  /// The name which is used for this Static Route.
  final String? name,

  /// The ID of the Virtual Network which the Virtual Hub is connected
  final String? remoteVirtualNetworkId,
  final String? resourceGroupName,

  /// A `routing` block as defined below.
  final List<GetVirtualHubConnectionRouting>? routings,

  /// The ID of the Virtual Hub within which this connection is created
  final String? virtualHubId,
  final String? virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'internetSecurityEnabled': ?internetSecurityEnabled,
      'name': ?name,
      'remoteVirtualNetworkId': ?remoteVirtualNetworkId,
      'resourceGroupName': ?resourceGroupName,
      'routings': ?switch (routings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualHubConnectionRouting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'virtualHubId': ?virtualHubId,
      'virtualHubName': ?virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internetSecurityEnabled: pulumi.decodeOptional(
        map['internetSecurityEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      remoteVirtualNetworkId: pulumi.decodeOptional(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routings: pulumi.decodeOptional(
        map['routings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualHubConnectionRouting.fromMap,
        ),
      ),
      virtualHubId: pulumi.decodeOptional(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeOptional(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
