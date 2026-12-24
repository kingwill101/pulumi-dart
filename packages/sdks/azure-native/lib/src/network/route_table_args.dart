// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route.dart';

/// {@template pulumi_network_route_table_args_doc}
/// The set of arguments for RouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_route_table_args_doc}
class const RouteTableArgs({
  /// Whether to disable the routes learned by BGP on that route table. True means disable.
  final pulumi.Input<bool?>? disableBgpRoutePropagation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route table.
  final pulumi.Input<String?>? routeTableName,

  /// Collection of routes contained within a route table.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<Route>?>? routes,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableBgpRoutePropagation': ?disableBgpRoutePropagation,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'routeTableName': ?routeTableName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Route>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) => pulumi.Input.encodeList<Route, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableBgpRoutePropagation: pulumi.decodeOptionalInput(
        map['disableBgpRoutePropagation'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTableName: pulumi.decodeOptionalInput(
        map['routeTableName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, Route.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
