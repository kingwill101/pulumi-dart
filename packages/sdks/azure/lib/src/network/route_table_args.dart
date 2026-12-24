// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_table_route.dart';

/// {@template pulumi_network_route_table_route_table_args_doc}
/// The set of arguments for RouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_route_table_route_table_args_doc}
class const RouteTableArgs({
  /// Boolean flag which controls propagation of routes learned by BGP on that route table. Defaults to `true`.
  final pulumi.Input<bool?>? bgpRoutePropagationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the route.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the route table. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A list of objects representing routes. Each object accepts the arguments documented below.
  ///
  /// &gt; **NOTE** Since `route` can be configured both inline and via the separate `azure.network.Route` resource, we have to explicitly set it to empty slice (`[]`) to remove it.
  final pulumi.Input<List<RouteTableRoute>?>? routes,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpRoutePropagationEnabled': ?bgpRoutePropagationEnabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<RouteTableRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpRoutePropagationEnabled: pulumi.decodeOptionalInput(
        map['bgpRoutePropagationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, RouteTableRoute.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
