// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_grpc_route_action_target.dart';

class const GatewayRouteSpecGrpcRouteAction({
  /// Target that traffic is routed to when a request matches the gateway route. See `spec.http2_route.action.target` Block for details.
  required final pulumi.Input<GatewayRouteSpecGrpcRouteActionTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecGrpcRouteActionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeObjectInput(
        map['target'],
        GatewayRouteSpecGrpcRouteActionTarget.fromMap,
      ),
    );
  }
}
