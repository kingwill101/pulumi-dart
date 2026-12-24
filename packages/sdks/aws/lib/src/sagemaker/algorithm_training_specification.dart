// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_training_specification_additional_s3_data_source.dart';
import 'algorithm_training_specification_metric_definition.dart';
import 'algorithm_training_specification_supported_hyper_parameter.dart';
import 'algorithm_training_specification_supported_tuning_job_objective_metric.dart';
import 'algorithm_training_specification_training_channel.dart';

class const AlgorithmTrainingSpecification({
  /// Additional training data to make available to the algorithm. See Additional S3 Data Source.
  final pulumi.Input<AlgorithmTrainingSpecificationAdditionalS3DataSource?>?
  additionalS3DataSource,

  /// List of metric definitions used to parse training logs. See Metric Definitions.
  final pulumi.Input<List<AlgorithmTrainingSpecificationMetricDefinition>?>?
  metricDefinitions,

  /// Hyperparameter definitions supported by the algorithm. See Supported Hyper Parameters.
  final pulumi.Input<
    List<AlgorithmTrainingSpecificationSupportedHyperParameter>?
  >?
  supportedHyperParameters,

  /// Instance types supported for training.
  required final pulumi.Input<List<String>> supportedTrainingInstanceTypes,

  /// Objective metrics supported for hyperparameter tuning jobs. See Supported Tuning Job Objective Metrics.
  final pulumi.Input<
    List<AlgorithmTrainingSpecificationSupportedTuningJobObjectiveMetric>?
  >?
  supportedTuningJobObjectiveMetrics,

  /// Whether the algorithm supports distributed training.
  final pulumi.Input<bool?>? supportsDistributedTraining,

  /// List of channel definitions supported for training. See Training Channels.
  required final pulumi.Input<
    List<AlgorithmTrainingSpecificationTrainingChannel>
  >
  trainingChannels,

  /// Training image URI.
  required final pulumi.Input<String> trainingImage,

  /// Digest of the training image.
  final pulumi.Input<String?>? trainingImageDigest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalS3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTrainingSpecificationAdditionalS3DataSource,
            Map<String, dynamic>
          >(additionalS3DataSource, (value) => value.toMap()),
      'metricDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlgorithmTrainingSpecificationMetricDefinition>,
            List<Map<String, dynamic>>
          >(
            metricDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmTrainingSpecificationMetricDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedHyperParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlgorithmTrainingSpecificationSupportedHyperParameter>,
            List<Map<String, dynamic>>
          >(
            supportedHyperParameters,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmTrainingSpecificationSupportedHyperParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedTrainingInstanceTypes': supportedTrainingInstanceTypes,
      'supportedTuningJobObjectiveMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AlgorithmTrainingSpecificationSupportedTuningJobObjectiveMetric
            >,
            List<Map<String, dynamic>>
          >(
            supportedTuningJobObjectiveMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmTrainingSpecificationSupportedTuningJobObjectiveMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportsDistributedTraining': ?supportsDistributedTraining,
      'trainingChannels':
          pulumi.Input.mapInputValue<
            List<AlgorithmTrainingSpecificationTrainingChannel>,
            List<Map<String, dynamic>>
          >(
            trainingChannels,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmTrainingSpecificationTrainingChannel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trainingImage': trainingImage,
      'trainingImageDigest': ?trainingImageDigest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalS3DataSource: pulumi.decodeOptionalObjectInput(
        map['additionalS3DataSource'],
        AlgorithmTrainingSpecificationAdditionalS3DataSource.fromMap,
      ),
      metricDefinitions: pulumi.decodeOptionalInput(
        map['metricDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmTrainingSpecificationMetricDefinition.fromMap,
        ),
      ),
      supportedHyperParameters: pulumi.decodeOptionalInput(
        map['supportedHyperParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmTrainingSpecificationSupportedHyperParameter.fromMap,
        ),
      ),
      supportedTrainingInstanceTypes: pulumi.decodeInput(
        map['supportedTrainingInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTuningJobObjectiveMetrics: pulumi.decodeOptionalInput(
        map['supportedTuningJobObjectiveMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmTrainingSpecificationSupportedTuningJobObjectiveMetric
              .fromMap,
        ),
      ),
      supportsDistributedTraining: pulumi.decodeOptionalInput(
        map['supportsDistributedTraining'],
        pulumi.decodeBool,
      ),
      trainingChannels: pulumi.decodeInput(
        map['trainingChannels'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmTrainingSpecificationTrainingChannel.fromMap,
        ),
      ),
      trainingImage: pulumi.decodeInput(
        map['trainingImage'],
        pulumi.decodeString,
      ),
      trainingImageDigest: pulumi.decodeOptionalInput(
        map['trainingImageDigest'],
        pulumi.decodeString,
      ),
    );
  }
}
