// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http2_route_action.dart';
import 'route_spec_http2_route_match.dart';
import 'route_spec_http2_route_retry_policy.dart';
import 'route_spec_http2_route_timeout.dart';

class const RouteSpecHttp2Route({
  /// Action to take if a match is determined. See `spec.tcp_route.action` Block for details.
  required final pulumi.Input<RouteSpecHttp2RouteAction> action,

  /// Criteria for determining a TCP request match. See `spec.tcp_route.match` Block for details.
  required final pulumi.Input<RouteSpecHttp2RouteMatch> match,

  /// Retry policy. See `spec.http_route.retry_policy` Block for details.
  final pulumi.Input<RouteSpecHttp2RouteRetryPolicy?>? retryPolicy,

  /// Types of timeouts. See `spec.tcp_route.timeout` Block for details.
  final pulumi.Input<RouteSpecHttp2RouteTimeout?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            RouteSpecHttp2RouteAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'match':
          pulumi.Input.mapInputValue<
            RouteSpecHttp2RouteMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2RouteRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            RouteSpecHttp2RouteTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RouteSpecHttp2RouteAction.fromMap,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        RouteSpecHttp2RouteMatch.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RouteSpecHttp2RouteRetryPolicy.fromMap,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        RouteSpecHttp2RouteTimeout.fromMap,
      ),
    );
  }
}
