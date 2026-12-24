// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http2_route_action_rewrite.dart';
import 'gateway_route_spec_http2_route_action_target.dart';

class const GatewayRouteSpecHttp2RouteAction({
  /// Gateway route action to rewrite. See `spec.http2_route.action.rewrite` Block for details.
  final pulumi.Input<GatewayRouteSpecHttp2RouteActionRewrite?>? rewrite,

  /// Target that traffic is routed to when a request matches the gateway route. See `spec.http2_route.action.target` Block for details.
  required final pulumi.Input<GatewayRouteSpecHttp2RouteActionTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrite':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2RouteActionRewrite,
            Map<String, dynamic>
          >(rewrite, (value) => value.toMap()),
      'target':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttp2RouteActionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrite: pulumi.decodeOptionalObjectInput(
        map['rewrite'],
        GatewayRouteSpecHttp2RouteActionRewrite.fromMap,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        GatewayRouteSpecHttp2RouteActionTarget.fromMap,
      ),
    );
  }
}
