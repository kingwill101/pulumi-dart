// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'propagated_route_table_response.dart';
import 'sub_resource_response.dart';
import 'vnet_routeget_p2s_vpn_gateway_p2s_vpn_connection_health_response.dart';

/// Routing Configuration indicating the associated and propagated route tables for this connection.
class const RoutingConfigurationgetP2sVpnGatewayP2sVpnConnectionHealthResponse({
  /// The resource id RouteTable associated with this RoutingConfiguration.
  final pulumi.Input<SubResourceResponse?>? associatedRouteTable,

  /// The resource id of the RouteMap associated with this RoutingConfiguration for inbound learned routes.
  final pulumi.Input<SubResourceResponse?>? inboundRouteMap,

  /// The resource id of theRouteMap associated with this RoutingConfiguration for outbound advertised routes.
  final pulumi.Input<SubResourceResponse?>? outboundRouteMap,

  /// The list of RouteTables to advertise the routes to.
  final pulumi.Input<PropagatedRouteTableResponse?>? propagatedRouteTables,

  /// List of routes that control routing from VirtualHub into a virtual network connection.
  final pulumi.Input<VnetRoutegetP2sVpnGatewayP2sVpnConnectionHealthResponse?>?
  vnetRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTable':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(associatedRouteTable, (value) => value.toMap()),
      'inboundRouteMap':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(inboundRouteMap, (value) => value.toMap()),
      'outboundRouteMap':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(outboundRouteMap, (value) => value.toMap()),
      'propagatedRouteTables':
          ?pulumi.Input.mapOptionalInputValue<
            PropagatedRouteTableResponse,
            Map<String, dynamic>
          >(propagatedRouteTables, (value) => value.toMap()),
      'vnetRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            VnetRoutegetP2sVpnGatewayP2sVpnConnectionHealthResponse,
            Map<String, dynamic>
          >(vnetRoutes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRouteTable: pulumi.decodeOptionalObjectInput(
        map['associatedRouteTable'],
        SubResourceResponse.fromMap,
      ),
      inboundRouteMap: pulumi.decodeOptionalObjectInput(
        map['inboundRouteMap'],
        SubResourceResponse.fromMap,
      ),
      outboundRouteMap: pulumi.decodeOptionalObjectInput(
        map['outboundRouteMap'],
        SubResourceResponse.fromMap,
      ),
      propagatedRouteTables: pulumi.decodeOptionalObjectInput(
        map['propagatedRouteTables'],
        PropagatedRouteTableResponse.fromMap,
      ),
      vnetRoutes: pulumi.decodeOptionalObjectInput(
        map['vnetRoutes'],
        VnetRoutegetP2sVpnGatewayP2sVpnConnectionHealthResponse.fromMap,
      ),
    );
  }
}
