// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_connection_routing_propagated_route_table.dart';

class const ExpressRouteConnectionRouting({
  /// The ID of the Virtual Hub Route Table associated with this Express Route Connection.
  final pulumi.Input<String?>? associatedRouteTableId,

  /// The ID of the Route Map associated with this Express Route Connection for inbound routes.
  final pulumi.Input<String?>? inboundRouteMapId,

  /// The ID of the Route Map associated with this Express Route Connection for outbound routes.
  final pulumi.Input<String?>? outboundRouteMapId,

  /// A `propagatedRouteTable` block as defined below.
  final pulumi.Input<ExpressRouteConnectionRoutingPropagatedRouteTable?>?
  propagatedRouteTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRouteTableId': ?associatedRouteTableId,
      'inboundRouteMapId': ?inboundRouteMapId,
      'outboundRouteMapId': ?outboundRouteMapId,
      'propagatedRouteTable':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteConnectionRoutingPropagatedRouteTable,
            Map<String, dynamic>
          >(propagatedRouteTable, (value) => value.toMap()),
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
        ExpressRouteConnectionRoutingPropagatedRouteTable.fromMap,
      ),
    );
  }
}
