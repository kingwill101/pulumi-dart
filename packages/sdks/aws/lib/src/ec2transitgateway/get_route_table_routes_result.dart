// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_table_routes_filter.dart';
import 'get_route_table_routes_route.dart';

/// Result data returned by getRouteTableRoutes.
class const GetRouteTableRoutesResult({
  final List<GetRouteTableRoutesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// List of Transit Gateway Routes.
  final List<GetRouteTableRoutesRoute>? routes,
  final String? transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouteTableRoutesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouteTableRoutesRoute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'transitGatewayRouteTableId': ?transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteTableRoutesFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteTableRoutesRoute.fromMap),
      ),
      transitGatewayRouteTableId: pulumi.decodeOptional(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
