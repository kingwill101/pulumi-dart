// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_connection_routing_propagated_route_table.dart';
import 'virtual_hub_connection_routing_static_vnet_route.dart';

class const VirtualHubConnectionRouting({
  /// The ID of the route table associated with this Virtual Hub connection.
  final pulumi.Input<String?>? associatedRouteTableId,

  /// The resource ID of the Route Map associated with this Routing Configuration for inbound learned routes.
  final pulumi.Input<String?>? inboundRouteMapId,

  /// The resource ID of the Route Map associated with this Routing Configuration for outbound advertised routes.
  final pulumi.Input<String?>? outboundRouteMapId,

  /// A `propagatedRouteTable` block as defined below.
  final pulumi.Input<VirtualHubConnectionRoutingPropagatedRouteTable?>?
  propagatedRouteTable,

  /// The static VNet local route override criteria that is used to determine whether NVA in spoke VNet is bypassed for traffic with destination in spoke VNet. Possible values are `Contains` and `Equal`. Defaults to `Contains`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? staticVnetLocalRouteOverrideCriteria,

  /// Whether the static routes should be propagated to the Virtual Hub. Defaults to `true`.
  final pulumi.Input<bool?>? staticVnetPropagateStaticRoutesEnabled,

  /// A `staticVnetRoute` block as defined below.
  final pulumi.Input<List<VirtualHubConnectionRoutingStaticVnetRoute>?>?
  staticVnetRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTableId': ?associatedRouteTableId,
      'inboundRouteMapId': ?inboundRouteMapId,
      'outboundRouteMapId': ?outboundRouteMapId,
      'propagatedRouteTable':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHubConnectionRoutingPropagatedRouteTable,
            Map<String, dynamic>
          >(propagatedRouteTable, (value) => value.toMap()),
      'staticVnetLocalRouteOverrideCriteria':
          ?staticVnetLocalRouteOverrideCriteria,
      'staticVnetPropagateStaticRoutesEnabled':
          ?staticVnetPropagateStaticRoutesEnabled,
      'staticVnetRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubConnectionRoutingStaticVnetRoute>,
            List<Map<String, dynamic>>
          >(
            staticVnetRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubConnectionRoutingStaticVnetRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRouteTableId: pulumi.decodeOptionalInput(
        map['associatedRouteTableId'],
        pulumi.decodeString,
      ),
      inboundRouteMapId: pulumi.decodeOptionalInput(
        map['inboundRouteMapId'],
        pulumi.decodeString,
      ),
      outboundRouteMapId: pulumi.decodeOptionalInput(
        map['outboundRouteMapId'],
        pulumi.decodeString,
      ),
      propagatedRouteTable: pulumi.decodeOptionalObjectInput(
        map['propagatedRouteTable'],
        VirtualHubConnectionRoutingPropagatedRouteTable.fromMap,
      ),
      staticVnetLocalRouteOverrideCriteria: pulumi.decodeOptionalInput(
        map['staticVnetLocalRouteOverrideCriteria'],
        pulumi.decodeString,
      ),
      staticVnetPropagateStaticRoutesEnabled: pulumi.decodeOptionalInput(
        map['staticVnetPropagateStaticRoutesEnabled'],
        pulumi.decodeBool,
      ),
      staticVnetRoutes: pulumi.decodeOptionalInput(
        map['staticVnetRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualHubConnectionRoutingStaticVnetRoute.fromMap,
        ),
      ),
    );
  }
}
