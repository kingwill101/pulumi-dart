// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_detector_configuration.dart';
import 'anomaly_detector_missing_data_action.dart';
import 'anomaly_detector_timeouts.dart';

/// {@template pulumi_amp_anomaly_detector_anomaly_detector_args_doc}
/// The set of arguments for AnomalyDetector.
/// {@endtemplate}
/// {@macro pulumi_amp_anomaly_detector_anomaly_detector_args_doc}
class const AnomalyDetectorArgs({
  /// Name of the anomaly detector.
  required final pulumi.Input<String> alias,

  /// Configuration block for the anomaly detector algorithm. See `configuration` below.
  required final pulumi.Input<AnomalyDetectorConfiguration> configuration,

  /// Interval in seconds at which the anomaly detector evaluates data.
  final pulumi.Input<int?>? evaluationIntervalInSeconds,

  /// Map of label key-value pairs used to scope the anomaly detector to specific time series.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configuration block for the action to take when data is missing. See `missingDataAction` below.
  required final pulumi.Input<AnomalyDetectorMissingDataAction>
  missingDataAction,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AnomalyDetectorTimeouts?>? timeouts,

  /// ID of the AMP workspace in which to create the anomaly detector.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'configuration':
          pulumi.Input.mapInputValue<
            AnomalyDetectorConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'evaluationIntervalInSeconds': ?evaluationIntervalInSeconds,
      'labels': ?labels,
      'missingDataAction':
          pulumi.Input.mapInputValue<
            AnomalyDetectorMissingDataAction,
            Map<String, dynamic>
          >(missingDataAction, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        AnomalyDetectorConfiguration.fromMap,
      ),
      evaluationIntervalInSeconds: pulumi.decodeOptionalInput(
        map['evaluationIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      missingDataAction: pulumi.decodeObjectInput(
        map['missingDataAction'],
        AnomalyDetectorMissingDataAction.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AnomalyDetectorTimeouts.fromMap,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
