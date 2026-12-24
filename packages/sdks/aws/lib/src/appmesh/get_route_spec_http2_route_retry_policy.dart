// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http2_route_retry_policy_per_retry_timeout.dart';

class const GetRouteSpecHttp2RouteRetryPolicy({
  required final pulumi.Input<List<String>> httpRetryEvents,
  required final pulumi.Input<int> maxRetries,
  required final pulumi.Input<
    List<GetRouteSpecHttp2RouteRetryPolicyPerRetryTimeout>
  >
  perRetryTimeouts,
  required final pulumi.Input<List<String>> tcpRetryEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpRetryEvents': httpRetryEvents,
      'maxRetries': maxRetries,
      'perRetryTimeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecHttp2RouteRetryPolicyPerRetryTimeout>,
            List<Map<String, dynamic>>
          >(
            perRetryTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttp2RouteRetryPolicyPerRetryTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcpRetryEvents': tcpRetryEvents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpRetryEvents: pulumi.decodeInput(
        map['httpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      perRetryTimeouts: pulumi.decodeInput(
        map['perRetryTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecHttp2RouteRetryPolicyPerRetryTimeout.fromMap,
        ),
      ),
      tcpRetryEvents: pulumi.decodeInput(
        map['tcpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
