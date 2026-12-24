// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_gateway_connection_routing_propagated_route_table.dart';

class const VpnGatewayConnectionRouting({
  /// The ID of the Route Table associated with this VPN Connection.
  required final pulumi.Input<String> associatedRouteTable,

  /// The resource ID of the Route Map associated with this Routing Configuration for inbound learned routes.
  final pulumi.Input<String?>? inboundRouteMapId,

  /// The resource ID of the Route Map associated with this Routing Configuration for outbound advertised routes.
  final pulumi.Input<String?>? outboundRouteMapId,

  /// A `propagatedRouteTable` block as defined below.
  final pulumi.Input<VpnGatewayConnectionRoutingPropagatedRouteTable?>?
  propagatedRouteTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTable': associatedRouteTable,
      'inboundRouteMapId': ?inboundRouteMapId,
      'outboundRouteMapId': ?outboundRouteMapId,
      'propagatedRouteTable':
          ?pulumi.Input.mapOptionalInputValue<
            VpnGatewayConnectionRoutingPropagatedRouteTable,
            Map<String, dynamic>
          >(propagatedRouteTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRouteTable: pulumi.decodeInput(
        map['associatedRouteTable'],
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
        VpnGatewayConnectionRoutingPropagatedRouteTable.fromMap,
      ),
    );
  }
}
