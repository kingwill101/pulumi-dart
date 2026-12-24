// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobConfigTuningJobCompletionCriteriaBestObjectiveNotImproving({
  /// Maximum training jobs without improvement before completion.
  final pulumi.Input<int?>? maxNumberOfTrainingJobsNotImproving,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNumberOfTrainingJobsNotImproving':
          ?maxNumberOfTrainingJobsNotImproving,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNumberOfTrainingJobsNotImproving: pulumi.decodeOptionalInput(
        map['maxNumberOfTrainingJobsNotImproving'],
        pulumi.decodeInt,
      ),
    );
  }
}
