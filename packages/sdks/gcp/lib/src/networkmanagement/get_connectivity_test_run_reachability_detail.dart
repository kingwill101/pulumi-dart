// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_test_run_reachability_detail_trace.dart';

class const GetConnectivityTestRunReachabilityDetail({
  /// (Output)
  /// Status of the connectivity test: RESULT_UNSPECIFIED, REACHABLE, UNREACHABLE, AMBIGUOUS or UNDETERMINED.
  required final pulumi.Input<String> result,

  /// (Output)
  /// List of connectivity test traces.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestRunReachabilityDetailTrace>
  >
  traces,

  /// (Output)
  /// Time when reachability details were determined. An RFC3339 timestamp in UTC time.
  /// This in the format of yyyy-MM-ddTHH:mm:ss.SSSZ.
  required final pulumi.Input<String> verifyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': result,
      'traces':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestRunReachabilityDetailTrace>,
            List<Map<String, dynamic>>
          >(
            traces,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestRunReachabilityDetailTrace,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verifyTime': verifyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      traces: pulumi.decodeInput(
        map['traces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestRunReachabilityDetailTrace.fromMap,
        ),
      ),
      verifyTime: pulumi.decodeInput(map['verifyTime'], pulumi.decodeString),
    );
  }
}
