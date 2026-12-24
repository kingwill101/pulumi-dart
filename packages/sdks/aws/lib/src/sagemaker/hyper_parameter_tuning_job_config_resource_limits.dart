// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobConfigResourceLimits({
  /// Maximum total training jobs.
  final pulumi.Input<int?>? maxNumberOfTrainingJobs,

  /// Maximum parallel training jobs.
  required final pulumi.Input<int> maxParallelTrainingJobs,

  /// Maximum total runtime in seconds.
  final pulumi.Input<int?>? maxRuntimeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNumberOfTrainingJobs': ?maxNumberOfTrainingJobs,
      'maxParallelTrainingJobs': maxParallelTrainingJobs,
      'maxRuntimeInSeconds': ?maxRuntimeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNumberOfTrainingJobs: pulumi.decodeOptionalInput(
        map['maxNumberOfTrainingJobs'],
        pulumi.decodeInt,
      ),
      maxParallelTrainingJobs: pulumi.decodeInput(
        map['maxParallelTrainingJobs'],
        pulumi.decodeInt,
      ),
      maxRuntimeInSeconds: pulumi.decodeOptionalInput(
        map['maxRuntimeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
