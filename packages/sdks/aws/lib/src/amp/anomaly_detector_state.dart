// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_detector_configuration.dart';
import 'anomaly_detector_missing_data_action.dart';
import 'anomaly_detector_timeouts.dart';

/// Input properties used for looking up and filtering AnomalyDetector resources.
class const AnomalyDetectorState({
  /// Name of the anomaly detector.
  final pulumi.Input<String?>? alias,

  /// ARN of the Anomaly Detector.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the anomaly detector algorithm. See `configuration` below.
  final pulumi.Input<AnomalyDetectorConfiguration?>? configuration,

  /// RFC3339 timestamp of when the anomaly detector was created.
  final pulumi.Input<String?>? createdAt,

  /// Interval in seconds at which the anomaly detector evaluates data.
  final pulumi.Input<int?>? evaluationIntervalInSeconds,

  /// Map of label key-value pairs used to scope the anomaly detector to specific time series.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configuration block for the action to take when data is missing. See `missingDataAction` below.
  final pulumi.Input<AnomalyDetectorMissingDataAction?>? missingDataAction,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AnomalyDetectorTimeouts?>? timeouts,

  /// ID of the AMP workspace in which to create the anomaly detector.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'evaluationIntervalInSeconds': ?evaluationIntervalInSeconds,
      'labels': ?labels,
      'missingDataAction':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorMissingDataAction,
            Map<String, dynamic>
          >(missingDataAction, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        AnomalyDetectorConfiguration.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      evaluationIntervalInSeconds: pulumi.decodeOptionalInput(
        map['evaluationIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      missingDataAction: pulumi.decodeOptionalObjectInput(
        map['missingDataAction'],
        AnomalyDetectorMissingDataAction.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AnomalyDetectorTimeouts.fromMap,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
