// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_grpc_route.dart';
import 'route_spec_http2_route.dart';
import 'route_spec_http_route.dart';
import 'route_spec_tcp_route.dart';

class const RouteSpec({
  /// gRPC routing information for the route. See `spec.grpc_route` Block for details.
  final pulumi.Input<RouteSpecGrpcRoute?>? grpcRoute,

  /// HTTP/2 routing information for the route. See `spec.http2_route` Block for details.
  final pulumi.Input<RouteSpecHttp2Route?>? http2Route,

  /// HTTP routing information for the route. See `spec.http_route` Block for details.
  final pulumi.Input<RouteSpecHttpRoute?>? httpRoute,

  /// Priority for the route, between `0` and `1000`. Routes are matched based on the specified value, where `0` is the highest priority.
  final pulumi.Input<int?>? priority,

  /// TCP routing information for the route. See `spec.tcp_route` Block for details.
  final pulumi.Input<RouteSpecTcpRoute?>? tcpRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRoute,
            Map<String, dynamic>
          >(grpcRoute, (value) => value.toMap()),
      'http2Route':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2Route,
            Map<String, dynamic>
          >(http2Route, (value) => value.toMap()),
      'httpRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttpRoute,
            Map<String, dynamic>
          >(httpRoute, (value) => value.toMap()),
      'priority': ?priority,
      'tcpRoute':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecTcpRoute,
            Map<String, dynamic>
          >(tcpRoute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcRoute: pulumi.decodeOptionalObjectInput(
        map['grpcRoute'],
        RouteSpecGrpcRoute.fromMap,
      ),
      http2Route: pulumi.decodeOptionalObjectInput(
        map['http2Route'],
        RouteSpecHttp2Route.fromMap,
      ),
      httpRoute: pulumi.decodeOptionalObjectInput(
        map['httpRoute'],
        RouteSpecHttpRoute.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      tcpRoute: pulumi.decodeOptionalObjectInput(
        map['tcpRoute'],
        RouteSpecTcpRoute.fromMap,
      ),
    );
  }
}
