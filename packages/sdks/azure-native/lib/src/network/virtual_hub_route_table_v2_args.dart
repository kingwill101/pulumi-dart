// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route_v2.dart';

/// {@template pulumi_network_virtual_hub_route_table_v2_args_doc}
/// The set of arguments for VirtualHubRouteTableV2.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_route_table_v2_args_doc}
class const VirtualHubRouteTableV2Args({
  /// List of all connections attached to this route table v2.
  final pulumi.Input<List<String>?>? attachedConnections,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualHubRouteTableV2.
  final pulumi.Input<String?>? routeTableName,

  /// List of all routes.
  final pulumi.Input<List<VirtualHubRouteV2>?>? routes,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedConnections': ?attachedConnections,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routeTableName': ?routeTableName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRouteV2>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubRouteV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedConnections: pulumi.decodeOptionalInput(
        map['attachedConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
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
        (value) => pulumi.decodeObjectList(value, VirtualHubRouteV2.fromMap),
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
