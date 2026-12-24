// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_routes.dart';

/// RouteTable for the subnet
class const VirtualNetworkPropertiesRouteTable({
  /// Etag - Gets a unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? id,

  /// Name - READ-ONLY; Resource name.
  final pulumi.Input<String?>? name,

  /// Routes - Collection of routes contained within a route table.
  final pulumi.Input<List<VirtualNetworkPropertiesRoutes>?>? routes,

  /// Type - READ-ONLY; Resource type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesRoutes>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesRoutes,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesRoutes.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
