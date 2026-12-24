// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_test_run_reachability_detail_trace_endpoint_info.dart';
import 'get_connectivity_test_run_reachability_detail_trace_step.dart';

class const GetConnectivityTestRunReachabilityDetailTrace({
  /// (Output)
  /// Derived from the source and destination endpoints definition specified by user request, and validated by the data plane model.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestRunReachabilityDetailTraceEndpointInfo>
  >
  endpointInfos,

  /// (Output)
  /// ID of the trace.
  required final pulumi.Input<int> forwardTraceId,

  /// (Output)
  /// A trace of a test contains multiple steps from the initial state to the final state (delivered, dropped, forwarded, or aborted).
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestRunReachabilityDetailTraceStep>
  >
  steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointInfos':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestRunReachabilityDetailTraceEndpointInfo>,
            List<Map<String, dynamic>>
          >(
            endpointInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestRunReachabilityDetailTraceEndpointInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forwardTraceId': forwardTraceId,
      'steps':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestRunReachabilityDetailTraceStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestRunReachabilityDetailTraceStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointInfos: pulumi.decodeInput(
        map['endpointInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestRunReachabilityDetailTraceEndpointInfo.fromMap,
        ),
      ),
      forwardTraceId: pulumi.decodeInput(
        map['forwardTraceId'],
        pulumi.decodeInt,
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestRunReachabilityDetailTraceStep.fromMap,
        ),
      ),
    );
  }
}
