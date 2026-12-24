// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_http_route_retry_policy_per_retry_timeout.dart';

class const GetRouteSpecHttpRouteRetryPolicy({
  required final pulumi.Input<List<String>> httpRetryEvents,
  required final pulumi.Input<int> maxRetries,
  required final pulumi.Input<
    List<GetRouteSpecHttpRouteRetryPolicyPerRetryTimeout>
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
            List<GetRouteSpecHttpRouteRetryPolicyPerRetryTimeout>,
            List<Map<String, dynamic>>
          >(
            perRetryTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecHttpRouteRetryPolicyPerRetryTimeout,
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
          GetRouteSpecHttpRouteRetryPolicyPerRetryTimeout.fromMap,
        ),
      ),
      tcpRetryEvents: pulumi.decodeInput(
        map['tcpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
