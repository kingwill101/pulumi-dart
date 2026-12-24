// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_algorithm_specification_metric_definition.dart';

class const HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecification({
  /// SageMaker algorithm ARN.
  final pulumi.Input<String?>? algorithmName,

  /// Metric extraction rules.
  final pulumi.Input<
    List<
      HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecificationMetricDefinition
    >?
  >?
  metricDefinitions,

  /// Container image used for training.
  final pulumi.Input<String?>? trainingImage,

  /// Training input mode.
  ///
  /// Provide exactly one of `algorithmName` or `trainingImage`.
  required final pulumi.Input<String> trainingInputMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithmName': ?algorithmName,
      'metricDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecificationMetricDefinition
            >,
            List<Map<String, dynamic>>
          >(
            metricDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecificationMetricDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trainingImage': ?trainingImage,
      'trainingInputMode': trainingInputMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithmName: pulumi.decodeOptionalInput(
        map['algorithmName'],
        pulumi.decodeString,
      ),
      metricDefinitions: pulumi.decodeOptionalInput(
        map['metricDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecificationMetricDefinition
              .fromMap,
        ),
      ),
      trainingImage: pulumi.decodeOptionalInput(
        map['trainingImage'],
        pulumi.decodeString,
      ),
      trainingInputMode: pulumi.decodeInput(
        map['trainingInputMode'],
        pulumi.decodeString,
      ),
    );
  }
}
