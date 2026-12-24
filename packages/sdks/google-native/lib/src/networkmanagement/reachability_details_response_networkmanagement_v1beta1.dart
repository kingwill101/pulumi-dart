// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_networkmanagement_v1beta1.dart';
import 'trace_response_networkmanagement_v1beta1.dart';

/// Results of the configuration analysis from the last run of the test.
class const ReachabilityDetailsResponseNetworkmanagementV1beta1({
  /// The details of a failure or a cancellation of reachability analysis.
  required final pulumi.Input<StatusResponseNetworkmanagementV1beta1> error,

  /// The overall result of the test's configuration analysis.
  required final pulumi.Input<String> result,

  /// Result may contain a list of traces if a test has multiple possible paths in the network, such as when destination endpoint is a load balancer with multiple backends.
  required final pulumi.Input<List<TraceResponseNetworkmanagementV1beta1>>
  traces,

  /// The time of the configuration analysis.
  required final pulumi.Input<String> verifyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'result': result,
      'traces':
          pulumi.Input.mapInputValue<
            List<TraceResponseNetworkmanagementV1beta1>,
            List<Map<String, dynamic>>
          >(
            traces,
            (value) =>
                pulumi.Input.encodeList<
                  TraceResponseNetworkmanagementV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verifyTime': verifyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseNetworkmanagementV1beta1.fromMap,
      ),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      traces: pulumi.decodeInput(
        map['traces'],
        (value) => pulumi.decodeObjectList(
          value,
          TraceResponseNetworkmanagementV1beta1.fromMap,
        ),
      ),
      verifyTime: pulumi.decodeInput(map['verifyTime'], pulumi.decodeString),
    );
  }
}
