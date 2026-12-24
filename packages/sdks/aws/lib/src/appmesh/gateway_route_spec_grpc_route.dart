// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_grpc_route_action.dart';
import 'gateway_route_spec_grpc_route_match.dart';

class const GatewayRouteSpecGrpcRoute({
  /// Action to take if a match is determined. See `spec.grpc_route.action` Block for details.
  required final pulumi.Input<GatewayRouteSpecGrpcRouteAction> action,

  /// Criteria for determining a request match. See `spec.grpc_route.match` Block for details.
  required final pulumi.Input<GatewayRouteSpecGrpcRouteMatch> match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecGrpcRouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecGrpcRouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GatewayRouteSpecGrpcRouteAction.fromMap,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        GatewayRouteSpecGrpcRouteMatch.fromMap,
      ),
    );
  }
}
