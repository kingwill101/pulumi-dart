// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_route.dart';

/// {@template pulumi_network_hub_route_table_args_doc}
/// The set of arguments for HubRouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_hub_route_table_args_doc}
class const HubRouteTableArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// List of labels associated with this route table.
  final pulumi.Input<List<String>?>? labels,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the RouteTable.
  final pulumi.Input<String?>? routeTableName,

  /// List of all routes.
  final pulumi.Input<List<HubRoute>?>? routes,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routeTableName': ?routeTableName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<HubRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) => pulumi.Input.encodeList<HubRoute, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
        (value) => pulumi.decodeObjectList(value, HubRoute.fromMap),
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
