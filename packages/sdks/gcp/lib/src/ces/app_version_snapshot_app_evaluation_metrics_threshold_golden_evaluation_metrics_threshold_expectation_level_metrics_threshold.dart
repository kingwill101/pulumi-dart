// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdExpectationLevelMetricsThreshold({
  /// (Output)
  /// The success threshold for individual tool invocation parameter
  /// correctness. Must be a float between 0 and 1. Default is 1.0.
  final pulumi.Input<double?>? toolInvocationParameterCorrectnessThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'toolInvocationParameterCorrectnessThreshold':
          ?toolInvocationParameterCorrectnessThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolInvocationParameterCorrectnessThreshold: pulumi.decodeOptionalInput(
        map['toolInvocationParameterCorrectnessThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
