// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iteration_result_response.dart';

class const MlStatisticsResponse({
  /// Results for all completed iterations.
  required final pulumi.Input<List<IterationResultResponse>> iterationResults,

  /// Maximum number of iterations specified as max_iterations in the 'CREATE MODEL' query. The actual number of iterations may be less than this number due to early stop.
  required final pulumi.Input<String> maxIterations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iterationResults':
          pulumi.Input.mapInputValue<
            List<IterationResultResponse>,
            List<Map<String, dynamic>>
          >(
            iterationResults,
            (value) =>
                pulumi.Input.encodeList<
                  IterationResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxIterations': maxIterations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iterationResults: pulumi.decodeInput(
        map['iterationResults'],
        (value) =>
            pulumi.decodeObjectList(value, IterationResultResponse.fromMap),
      ),
      maxIterations: pulumi.decodeInput(
        map['maxIterations'],
        pulumi.decodeString,
      ),
    );
  }
}
