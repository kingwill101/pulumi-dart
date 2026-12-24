// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionStoppingCondition({
  /// Maximum pending time in seconds.
  final pulumi.Input<int?>? maxPendingTimeInSeconds,

  /// Maximum runtime in seconds.
  final pulumi.Input<int?>? maxRuntimeInSeconds,

  /// Maximum wait time in seconds.
  final pulumi.Input<int?>? maxWaitTimeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPendingTimeInSeconds': ?maxPendingTimeInSeconds,
      'maxRuntimeInSeconds': ?maxRuntimeInSeconds,
      'maxWaitTimeInSeconds': ?maxWaitTimeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPendingTimeInSeconds: pulumi.decodeOptionalInput(
        map['maxPendingTimeInSeconds'],
        pulumi.decodeInt,
      ),
      maxRuntimeInSeconds: pulumi.decodeOptionalInput(
        map['maxRuntimeInSeconds'],
        pulumi.decodeInt,
      ),
      maxWaitTimeInSeconds: pulumi.decodeOptionalInput(
        map['maxWaitTimeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
