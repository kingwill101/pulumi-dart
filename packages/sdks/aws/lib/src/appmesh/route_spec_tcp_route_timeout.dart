// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_tcp_route_timeout_idle.dart';

class const RouteSpecTcpRouteTimeout({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.tcp_route.timeout.idle` Block for details.
  final pulumi.Input<RouteSpecTcpRouteTimeoutIdle?>? idle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecTcpRouteTimeoutIdle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        RouteSpecTcpRouteTimeoutIdle.fromMap,
      ),
    );
  }
}
