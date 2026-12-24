// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';
import 'trace_response.dart';

/// Results of the configuration analysis from the last run of the test.
class const ReachabilityDetailsResponse({
  /// The details of a failure or a cancellation of reachability analysis.
  required final pulumi.Input<StatusResponse> error,

  /// The overall result of the test's configuration analysis.
  required final pulumi.Input<String> result,

  /// Result may contain a list of traces if a test has multiple possible paths in the network, such as when destination endpoint is a load balancer with multiple backends.
  required final pulumi.Input<List<TraceResponse>> traces,

  /// The time of the configuration analysis.
  required final pulumi.Input<String> verifyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'result': result,
      'traces':
          pulumi.Input.mapInputValue<
            List<TraceResponse>,
            List<Map<String, dynamic>>
          >(
            traces,
            (value) =>
                pulumi.Input.encodeList<TraceResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'verifyTime': verifyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      traces: pulumi.decodeInput(
        map['traces'],
        (value) => pulumi.decodeObjectList(value, TraceResponse.fromMap),
      ),
      verifyTime: pulumi.decodeInput(map['verifyTime'], pulumi.decodeString),
    );
  }
}
