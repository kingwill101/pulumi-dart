// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_hub_connection_routing_propagated_route_table.dart';
import 'get_virtual_hub_connection_routing_static_vnet_route.dart';

class const GetVirtualHubConnectionRouting({
  /// The ID of the route table associated with this Virtual Hub connection.
  required final pulumi.Input<String> associatedRouteTableId,

  /// The ID of the Route Map associated with this Routing Configuration for inbound learned routes.
  required final pulumi.Input<String> inboundRouteMapId,

  /// The ID of the Route Map associated with this Routing Configuration for outbound advertised routes.
  required final pulumi.Input<String> outboundRouteMapId,

  /// A `propagatedRouteTable` block as defined below.
  required final pulumi.Input<
    List<GetVirtualHubConnectionRoutingPropagatedRouteTable>
  >
  propagatedRouteTables,

  /// The static VNet local route override criteria that is used to determine whether NVA in spoke VNet is bypassed for traffic with destination in spoke VNet.
  required final pulumi.Input<String> staticVnetLocalRouteOverrideCriteria,

  /// Whether the static routes should be propagated to the Virtual Hub or not.
  required final pulumi.Input<bool> staticVnetPropagateStaticRoutesEnabled,

  /// A `staticVnetRoute` block as defined below.
  required final pulumi.Input<
    List<GetVirtualHubConnectionRoutingStaticVnetRoute>
  >
  staticVnetRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTableId': associatedRouteTableId,
      'inboundRouteMapId': inboundRouteMapId,
      'outboundRouteMapId': outboundRouteMapId,
      'propagatedRouteTables':
          pulumi.Input.mapInputValue<
            List<GetVirtualHubConnectionRoutingPropagatedRouteTable>,
            List<Map<String, dynamic>>
          >(
            propagatedRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualHubConnectionRoutingPropagatedRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'staticVnetLocalRouteOverrideCriteria':
          staticVnetLocalRouteOverrideCriteria,
      'staticVnetPropagateStaticRoutesEnabled':
          staticVnetPropagateStaticRoutesEnabled,
      'staticVnetRoutes':
          pulumi.Input.mapInputValue<
            List<GetVirtualHubConnectionRoutingStaticVnetRoute>,
            List<Map<String, dynamic>>
          >(
            staticVnetRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualHubConnectionRoutingStaticVnetRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRouteTableId: pulumi.decodeInput(
        map['associatedRouteTableId'],
        pulumi.decodeString,
      ),
      inboundRouteMapId: pulumi.decodeInput(
        map['inboundRouteMapId'],
        pulumi.decodeString,
      ),
      outboundRouteMapId: pulumi.decodeInput(
        map['outboundRouteMapId'],
        pulumi.decodeString,
      ),
      propagatedRouteTables: pulumi.decodeInput(
        map['propagatedRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualHubConnectionRoutingPropagatedRouteTable.fromMap,
        ),
      ),
      staticVnetLocalRouteOverrideCriteria: pulumi.decodeInput(
        map['staticVnetLocalRouteOverrideCriteria'],
        pulumi.decodeString,
      ),
      staticVnetPropagateStaticRoutesEnabled: pulumi.decodeInput(
        map['staticVnetPropagateStaticRoutesEnabled'],
        pulumi.decodeBool,
      ),
      staticVnetRoutes: pulumi.decodeInput(
        map['staticVnetRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualHubConnectionRoutingStaticVnetRoute.fromMap,
        ),
      ),
    );
  }
}
