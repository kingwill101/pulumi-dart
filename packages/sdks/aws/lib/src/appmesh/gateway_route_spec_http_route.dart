// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_action.dart';
import 'gateway_route_spec_http_route_match.dart';

class const GatewayRouteSpecHttpRoute({
  /// Action to take if a match is determined. See `spec.http_route.action` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttpRouteAction> action,

  /// Criteria for determining a request match. See `spec.http_route.match` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttpRouteMatch> match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttpRouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttpRouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GatewayRouteSpecHttpRouteAction.fromMap,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        GatewayRouteSpecHttpRouteMatch.fromMap,
      ),
    );
  }
}
