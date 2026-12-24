// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_tcp_route_action.dart';
import 'route_spec_tcp_route_match.dart';
import 'route_spec_tcp_route_timeout.dart';

class const RouteSpecTcpRoute({
  /// Action to take if a match is determined. See `spec.tcp_route.action` Block for details.
  required final pulumi.Input<RouteSpecTcpRouteAction> action,

  /// Criteria for determining a TCP request match. See `spec.tcp_route.match` Block for details.
  final pulumi.Input<RouteSpecTcpRouteMatch?>? match,

  /// Types of timeouts. See `spec.tcp_route.timeout` Block for details.
  final pulumi.Input<RouteSpecTcpRouteTimeout?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            RouteSpecTcpRouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecTcpRouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecTcpRouteTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RouteSpecTcpRouteAction.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        RouteSpecTcpRouteMatch.fromMap,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        RouteSpecTcpRouteTimeout.fromMap,
      ),
    );
  }
}
