// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_grpc_route_action.dart';
import 'route_spec_grpc_route_match.dart';
import 'route_spec_grpc_route_retry_policy.dart';
import 'route_spec_grpc_route_timeout.dart';

class const RouteSpecGrpcRoute({
  /// Action to take if a match is determined. See `spec.tcp_route.action` Block for details.
  required final pulumi.Input<RouteSpecGrpcRouteAction> action,

  /// Criteria for determining a TCP request match. See `spec.tcp_route.match` Block for details.
  final pulumi.Input<RouteSpecGrpcRouteMatch?>? match,

  /// Retry policy. See `spec.http_route.retry_policy` Block for details.
  final pulumi.Input<RouteSpecGrpcRouteRetryPolicy?>? retryPolicy,

  /// Types of timeouts. See `spec.tcp_route.timeout` Block for details.
  final pulumi.Input<RouteSpecGrpcRouteTimeout?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            RouteSpecGrpcRouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRouteRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecGrpcRouteTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RouteSpecGrpcRouteAction.fromMap,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        RouteSpecGrpcRouteMatch.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RouteSpecGrpcRouteRetryPolicy.fromMap,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        RouteSpecGrpcRouteTimeout.fromMap,
      ),
    );
  }
}
