// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_http2_route_retry_policy_per_retry_timeout.dart';

class const RouteSpecHttp2RouteRetryPolicy({
  /// List of HTTP retry events. Valid values: `client-error` (HTTP status code 409), `gateway-error` (HTTP status codes 502, 503, and 504), `server-error` (HTTP status codes 500, 501, 502, 503, 504, 505, 506, 507, 508, 510, and 511), `stream-error` (retry on refused stream).
  final pulumi.Input<List<String>?>? httpRetryEvents,

  /// Maximum number of retries.
  required final pulumi.Input<int> maxRetries,

  /// Per-retry timeout. See `spec.http_route.retry_policy.per_retry_timeout` Block for details.
  required final pulumi.Input<RouteSpecHttp2RouteRetryPolicyPerRetryTimeout>
  perRetryTimeout,

  /// List of TCP retry events. The only valid value is `connection-error`. You must specify at least one value for `httpRetryEvents`, or at least one value for `tcpRetryEvents`.
  final pulumi.Input<List<String>?>? tcpRetryEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpRetryEvents': ?httpRetryEvents,
      'maxRetries': maxRetries,
      'perRetryTimeout':
          pulumi.Input.mapInputValue<
            RouteSpecHttp2RouteRetryPolicyPerRetryTimeout,
            Map<String, dynamic>
          >(perRetryTimeout, (value) => value.toMap()),
      'tcpRetryEvents': ?tcpRetryEvents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpRetryEvents: pulumi.decodeOptionalInput(
        map['httpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      perRetryTimeout: pulumi.decodeObjectInput(
        map['perRetryTimeout'],
        RouteSpecHttp2RouteRetryPolicyPerRetryTimeout.fromMap,
      ),
      tcpRetryEvents: pulumi.decodeOptionalInput(
        map['tcpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
