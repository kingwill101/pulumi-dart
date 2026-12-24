// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_inputs_batch_transform_input_dataset_format.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInput({
  /// Amazon S3 location being used to capture the data.
  required final pulumi.Input<String> dataCapturedDestinationS3Uri,

  /// Dataset format for the batch transform job. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInputDatasetFormat
  >
  datasetFormat,

  /// Monitoring jobs subtract this time from the end time.
  final pulumi.Input<String?>? endTimeOffset,

  /// Attributes of the input data to exclude from the analysis.
  final pulumi.Input<String?>? excludeFeaturesAttribute,

  /// Attributes of the input data that are the input features.
  final pulumi.Input<String?>? featuresAttribute,

  /// Attribute of the input data that represents the ground truth label.
  final pulumi.Input<String?>? inferenceAttribute,

  /// Path to the filesystem where the batch transform data is available to the container.
  required final pulumi.Input<String> localPath,

  /// In a classification problem, the attribute that represents the class probability.
  final pulumi.Input<String?>? probabilityAttribute,

  /// Threshold for the class probability to be evaluated as a positive result.
  final pulumi.Input<double?>? probabilityThresholdAttribute,

  /// Whether input data distributed in Amazon S3 is fully replicated or sharded by an S3 key. Valid values: `FullyReplicated`, `ShardedByS3Key`.
  final pulumi.Input<String?>? s3DataDistributionType,

  /// Input mode for transferring data for the monitoring job. Valid values: `Pipe`, `File`.
  final pulumi.Input<String?>? s3InputMode,

  /// Monitoring jobs subtract this time from the start time.
  final pulumi.Input<String?>? startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCapturedDestinationS3Uri': dataCapturedDestinationS3Uri,
      'datasetFormat':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInputDatasetFormat,
            Map<String, dynamic>
          >(datasetFormat, (value) => value.toMap()),
      'endTimeOffset': ?endTimeOffset,
      'excludeFeaturesAttribute': ?excludeFeaturesAttribute,
      'featuresAttribute': ?featuresAttribute,
      'inferenceAttribute': ?inferenceAttribute,
      'localPath': localPath,
      'probabilityAttribute': ?probabilityAttribute,
      'probabilityThresholdAttribute': ?probabilityThresholdAttribute,
      's3DataDistributionType': ?s3DataDistributionType,
      's3InputMode': ?s3InputMode,
      'startTimeOffset': ?startTimeOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCapturedDestinationS3Uri: pulumi.decodeInput(
        map['dataCapturedDestinationS3Uri'],
        pulumi.decodeString,
      ),
      datasetFormat: pulumi.decodeObjectInput(
        map['datasetFormat'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInputDatasetFormat
            .fromMap,
      ),
      endTimeOffset: pulumi.decodeOptionalInput(
        map['endTimeOffset'],
        pulumi.decodeString,
      ),
      excludeFeaturesAttribute: pulumi.decodeOptionalInput(
        map['excludeFeaturesAttribute'],
        pulumi.decodeString,
      ),
      featuresAttribute: pulumi.decodeOptionalInput(
        map['featuresAttribute'],
        pulumi.decodeString,
      ),
      inferenceAttribute: pulumi.decodeOptionalInput(
        map['inferenceAttribute'],
        pulumi.decodeString,
      ),
      localPath: pulumi.decodeInput(map['localPath'], pulumi.decodeString),
      probabilityAttribute: pulumi.decodeOptionalInput(
        map['probabilityAttribute'],
        pulumi.decodeString,
      ),
      probabilityThresholdAttribute: pulumi.decodeOptionalInput(
        map['probabilityThresholdAttribute'],
        pulumi.decodeNumber,
      ),
      s3DataDistributionType: pulumi.decodeOptionalInput(
        map['s3DataDistributionType'],
        pulumi.decodeString,
      ),
      s3InputMode: pulumi.decodeOptionalInput(
        map['s3InputMode'],
        pulumi.decodeString,
      ),
      startTimeOffset: pulumi.decodeOptionalInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
