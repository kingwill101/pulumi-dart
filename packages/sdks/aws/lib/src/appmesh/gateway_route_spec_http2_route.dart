// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http2_route_action.dart';
import 'gateway_route_spec_http2_route_match.dart';

class const GatewayRouteSpecHttp2Route({
  /// Action to take if a match is determined. See `spec.http2_route.action` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttp2RouteAction> action,

  /// Criteria for determining a request match. See `spec.http2_route.match` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttp2RouteMatch> match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttp2RouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttp2RouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GatewayRouteSpecHttp2RouteAction.fromMap,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        GatewayRouteSpecHttp2RouteMatch.fromMap,
      ),
    );
  }
}
