// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'point_to_point_vpn_gateway_connection_configuration_route_propagated_route_table.dart';

class const PointToPointVpnGatewayConnectionConfigurationRoute({
  /// The Virtual Hub Route Table resource id associated with this Routing Configuration.
  required final pulumi.Input<String> associatedRouteTableId,

  /// The resource ID of the Route Map associated with this Routing Configuration for inbound learned routes.
  final pulumi.Input<String?>? inboundRouteMapId,

  /// The resource ID of the Route Map associated with this Routing Configuration for outbound advertised routes.
  final pulumi.Input<String?>? outboundRouteMapId,

  /// A `propagatedRouteTable` block as defined below.
  final pulumi.Input<
    PointToPointVpnGatewayConnectionConfigurationRoutePropagatedRouteTable?
  >?
  propagatedRouteTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTableId': associatedRouteTableId,
      'inboundRouteMapId': ?inboundRouteMapId,
      'outboundRouteMapId': ?outboundRouteMapId,
      'propagatedRouteTable':
          ?pulumi.Input.mapOptionalInputValue<
            PointToPointVpnGatewayConnectionConfigurationRoutePropagatedRouteTable,
            Map<String, dynamic>
          >(propagatedRouteTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRouteTableId: pulumi.decodeInput(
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
        PointToPointVpnGatewayConnectionConfigurationRoutePropagatedRouteTable
            .fromMap,
      ),
    );
  }
}
