// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_action_rewrite.dart';
import 'gateway_route_spec_http_route_action_target.dart';

class const GatewayRouteSpecHttpRouteAction({
  /// Gateway route action to rewrite. See `spec.http2_route.action.rewrite` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRouteActionRewrite?>? rewrite,

  /// Target that traffic is routed to when a request matches the gateway route. See `spec.http2_route.action.target` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttpRouteActionTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrite':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteActionRewrite,
            Map<String, dynamic>
          >(rewrite, (value) => value.toMap()),
      'target':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttpRouteActionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrite: pulumi.decodeOptionalObjectInput(
        map['rewrite'],
        GatewayRouteSpecHttpRouteActionRewrite.fromMap,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        GatewayRouteSpecHttpRouteActionTarget.fromMap,
      ),
    );
  }
}
