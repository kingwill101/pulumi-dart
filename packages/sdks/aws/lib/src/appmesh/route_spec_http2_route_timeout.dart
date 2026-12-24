// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http2_route_timeout_idle.dart';
import 'route_spec_http2_route_timeout_per_request.dart';

class const RouteSpecHttp2RouteTimeout({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.tcp_route.timeout.idle` Block for details.
  final pulumi.Input<RouteSpecHttp2RouteTimeoutIdle?>? idle,

  /// Per request timeout. See `spec.http_route.timeout.per_request` Block for details.
  final pulumi.Input<RouteSpecHttp2RouteTimeoutPerRequest?>? perRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2RouteTimeoutIdle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
      'perRequest':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2RouteTimeoutPerRequest,
            Map<String, dynamic>
          >(perRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        RouteSpecHttp2RouteTimeoutIdle.fromMap,
      ),
      perRequest: pulumi.decodeOptionalObjectInput(
        map['perRequest'],
        RouteSpecHttp2RouteTimeoutPerRequest.fromMap,
      ),
    );
  }
}
