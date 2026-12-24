// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_retry_policy_per_retry_timeout.dart';

class const GetRouteSpecGrpcRouteRetryPolicy({
  required final pulumi.Input<List<String>> grpcRetryEvents,
  required final pulumi.Input<List<String>> httpRetryEvents,
  required final pulumi.Input<int> maxRetries,
  required final pulumi.Input<
    List<GetRouteSpecGrpcRouteRetryPolicyPerRetryTimeout>
  >
  perRetryTimeouts,
  required final pulumi.Input<List<String>> tcpRetryEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcRetryEvents': grpcRetryEvents,
      'httpRetryEvents': httpRetryEvents,
      'maxRetries': maxRetries,
      'perRetryTimeouts':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteRetryPolicyPerRetryTimeout>,
            List<Map<String, dynamic>>
          >(
            perRetryTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteRetryPolicyPerRetryTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcpRetryEvents': tcpRetryEvents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcRetryEvents: pulumi.decodeInput(
        map['grpcRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpRetryEvents: pulumi.decodeInput(
        map['httpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      perRetryTimeouts: pulumi.decodeInput(
        map['perRetryTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteRetryPolicyPerRetryTimeout.fromMap,
        ),
      ),
      tcpRetryEvents: pulumi.decodeInput(
        map['tcpRetryEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
