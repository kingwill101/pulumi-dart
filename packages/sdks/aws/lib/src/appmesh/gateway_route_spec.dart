// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_grpc_route.dart';
import 'gateway_route_spec_http2_route.dart';
import 'gateway_route_spec_http_route.dart';

class const GatewayRouteSpec({
  /// Specification of a gRPC gateway route. See `grpcRoute` Block for details.
  final pulumi.Input<GatewayRouteSpecGrpcRoute?>? grpcRoute,

  /// Specification of an HTTP/2 gateway route. See `http2Route` Block for details.
  final pulumi.Input<GatewayRouteSpecHttp2Route?>? http2Route,

  /// Specification of an HTTP gateway route. See `httpRoute` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRoute?>? httpRoute,

  /// Priority for the gateway route, between `0` and `1000`.
  final pulumi.Input<int?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcRoute':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecGrpcRoute,
            Map<String, dynamic>
          >(grpcRoute, (value) => value.toMap()),
      'http2Route':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2Route,
            Map<String, dynamic>
          >(http2Route, (value) => value.toMap()),
      'httpRoute':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRoute,
            Map<String, dynamic>
          >(httpRoute, (value) => value.toMap()),
      'priority': ?priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcRoute: pulumi.decodeOptionalObjectInput(
        map['grpcRoute'],
        GatewayRouteSpecGrpcRoute.fromMap,
      ),
      http2Route: pulumi.decodeOptionalObjectInput(
        map['http2Route'],
        GatewayRouteSpecHttp2Route.fromMap,
      ),
      httpRoute: pulumi.decodeOptionalObjectInput(
        map['httpRoute'],
        GatewayRouteSpecHttpRoute.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
    );
  }
}
