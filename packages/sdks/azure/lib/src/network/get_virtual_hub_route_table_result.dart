// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_hub_route_table_route.dart';

/// Result data returned by getVirtualHubRouteTable.
class const GetVirtualHubRouteTableResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of labels associated with this route table.
  final List<String>? labels,

  /// The name which is used for this route.
  final String? name,
  final String? resourceGroupName,

  /// A `route` block as defined below.
  final List<GetVirtualHubRouteTableRoute>? routes,

  /// The ID of the Virtual Hub within which this route table is created
  final String? virtualHubId,
  final String? virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualHubRouteTableRoute,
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
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualHubRouteTableRoute.fromMap,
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
