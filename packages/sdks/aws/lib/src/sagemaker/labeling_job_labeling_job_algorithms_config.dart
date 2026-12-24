// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_labeling_job_algorithms_config_labeling_job_resource_config.dart';

class const LabelingJobLabelingJobAlgorithmsConfig({
  /// ARN of the final model used for auto-labeling.
  final pulumi.Input<String?>? initialActiveLearningModelArn,

  /// ARN of the algorithm used for auto-labeling.
  required final pulumi.Input<String> labelingJobAlgorithmSpecificationArn,

  /// Configuration information for the labeling job. Fields are documented below.
  final pulumi.Input<
    LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfig?
  >?
  labelingJobResourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialActiveLearningModelArn': ?initialActiveLearningModelArn,
      'labelingJobAlgorithmSpecificationArn':
          labelingJobAlgorithmSpecificationArn,
      'labelingJobResourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfig,
            Map<String, dynamic>
          >(labelingJobResourceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialActiveLearningModelArn: pulumi.decodeOptionalInput(
        map['initialActiveLearningModelArn'],
        pulumi.decodeString,
      ),
      labelingJobAlgorithmSpecificationArn: pulumi.decodeInput(
        map['labelingJobAlgorithmSpecificationArn'],
        pulumi.decodeString,
      ),
      labelingJobResourceConfig: pulumi.decodeOptionalObjectInput(
        map['labelingJobResourceConfig'],
        LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfig.fromMap,
      ),
    );
  }
}
