// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_algorithm_specification_metric_definition.dart';
import 'training_job_algorithm_specification_training_image_config.dart';

class const TrainingJobAlgorithmSpecification({
  /// Name or ARN of the algorithm resource to use for the training job.
  final pulumi.Input<String?>? algorithmName,

  /// List of arguments for the container entrypoint. Maximum of 100 entries.
  final pulumi.Input<List<String>?>? containerArguments,

  /// List of entrypoint commands for the container. Maximum of 100 entries.
  final pulumi.Input<List<String>?>? containerEntrypoints,

  /// Whether to enable SageMaker AI metrics time series collection.
  final pulumi.Input<bool?>? enableSagemakerMetricsTimeSeries,

  /// List of metric definitions for the training job. Maximum of 40. Use this to extract custom metrics from your own training container logs. SageMaker can still publish built-in metrics for built-in algorithms and supported prebuilt images when this block is omitted. See `metricDefinitions` below.
  final pulumi.Input<List<TrainingJobAlgorithmSpecificationMetricDefinition>?>?
  metricDefinitions,

  /// Registry path of the Docker image that contains the training algorithm.
  final pulumi.Input<String?>? trainingImage,

  /// Training image configuration. See `trainingImageConfig` below.
  final pulumi.Input<TrainingJobAlgorithmSpecificationTrainingImageConfig?>?
  trainingImageConfig,

  /// Input mode for the training data. Valid values: `File`, `Pipe`, `FastFile`.
  final pulumi.Input<String?>? trainingInputMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithmName': ?algorithmName,
      'containerArguments': ?containerArguments,
      'containerEntrypoints': ?containerEntrypoints,
      'enableSagemakerMetricsTimeSeries': ?enableSagemakerMetricsTimeSeries,
      'metricDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrainingJobAlgorithmSpecificationMetricDefinition>,
            List<Map<String, dynamic>>
          >(
            metricDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  TrainingJobAlgorithmSpecificationMetricDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trainingImage': ?trainingImage,
      'trainingImageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobAlgorithmSpecificationTrainingImageConfig,
            Map<String, dynamic>
          >(trainingImageConfig, (value) => value.toMap()),
      'trainingInputMode': ?trainingInputMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithmName: pulumi.decodeOptionalInput(
        map['algorithmName'],
        pulumi.decodeString,
      ),
      containerArguments: pulumi.decodeOptionalInput(
        map['containerArguments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerEntrypoints: pulumi.decodeOptionalInput(
        map['containerEntrypoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableSagemakerMetricsTimeSeries: pulumi.decodeOptionalInput(
        map['enableSagemakerMetricsTimeSeries'],
        pulumi.decodeBool,
      ),
      metricDefinitions: pulumi.decodeOptionalInput(
        map['metricDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          TrainingJobAlgorithmSpecificationMetricDefinition.fromMap,
        ),
      ),
      trainingImage: pulumi.decodeOptionalInput(
        map['trainingImage'],
        pulumi.decodeString,
      ),
      trainingImageConfig: pulumi.decodeOptionalObjectInput(
        map['trainingImageConfig'],
        TrainingJobAlgorithmSpecificationTrainingImageConfig.fromMap,
      ),
      trainingInputMode: pulumi.decodeOptionalInput(
        map['trainingInputMode'],
        pulumi.decodeString,
      ),
    );
  }
}
