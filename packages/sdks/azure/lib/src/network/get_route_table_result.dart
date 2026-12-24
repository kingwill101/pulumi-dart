// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_table_route.dart';

/// Result data returned by getRouteTable.
class const GetRouteTableResult({
  /// Boolean flag which controls propagation of routes learned by BGP on that route table.
  final bool? bgpRoutePropagationEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which the Route Table exists.
  final String? location,

  /// The name of the Route.
  final String? name,
  final String? resourceGroupName,

  /// One or more `route` blocks as documented below.
  final List<GetRouteTableRoute>? routes,

  /// The collection of Subnets associated with this route table.
  final List<String>? subnets,

  /// A mapping of tags assigned to the Route Table.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpRoutePropagationEnabled': ?bgpRoutePropagationEnabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouteTableRoute, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subnets': ?subnets,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpRoutePropagationEnabled: pulumi.decodeOptional(
        map['bgpRoutePropagationEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, GetRouteTableRoute.fromMap),
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
