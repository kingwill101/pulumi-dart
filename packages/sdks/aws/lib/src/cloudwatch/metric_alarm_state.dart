// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alarm_evaluation_criteria.dart';
import 'metric_alarm_evaluation_window.dart';
import 'metric_alarm_metric_query.dart';
import 'metric_alarm_warm_up_configuration.dart';

/// Input properties used for looking up and filtering MetricAlarm resources.
class const MetricAlarmState({
  /// Indicates whether or not actions should be executed during any changes to the alarm's state. Defaults to `true`.
  final pulumi.Input<bool?>? actionsEnabled,

  /// List of actions to execute when this alarm transitions into an ALARM state from any other state. Each action is specified as an ARN.
  final pulumi.Input<List<dynamic>?>? alarmActions,

  /// The description for the alarm.
  final pulumi.Input<String?>? alarmDescription,

  /// The ARN of the CloudWatch Metric Alarm.
  final pulumi.Input<String?>? arn,

  /// The arithmetic operation to use when comparing the specified Statistic and Threshold. The specified Statistic value is used as the first operand. Either of the following is supported: `GreaterThanOrEqualToThreshold`, `GreaterThanThreshold`, `LessThanThreshold`, `LessThanOrEqualToThreshold`. Additionally, the values  `LessThanLowerOrGreaterThanUpperThreshold`, `LessThanLowerThreshold`, and `GreaterThanUpperThreshold` are used only for alarms based on anomaly detection models.
  final pulumi.Input<String?>? comparisonOperator,

  /// The number of data points that must be breaching to trigger the alarm.
  final pulumi.Input<int?>? datapointsToAlarm,

  /// The dimensions for the alarm's associated metric.  For the list of available dimensions see the AWS documentation [here](http://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/CW_Support_For_AWS.html).
  final pulumi.Input<Map<String, String>?>? dimensions,

  /// Used only for alarms based on percentiles.
  /// If you specify `ignore`, the alarm state will not change during periods with too few data points to be statistically significant.
  /// If you specify `evaluate` or omit this parameter, the alarm will always be evaluated and possibly change state no matter how many data points are available.
  /// The following values are supported: `ignore`, and `evaluate`.
  final pulumi.Input<String?>? evaluateLowSampleCountPercentiles,

  /// The evaluation criteria for PromQL alarms. Cannot be used with traditional metric alarm parameters.
  final pulumi.Input<MetricAlarmEvaluationCriteria?>? evaluationCriteria,

  /// The frequency, in seconds, at which the alarm is evaluated. Valid values are `10`, `20`, `30`, and any multiple of `60`. Required when using `evaluationCriteria`.
  final pulumi.Input<int?>? evaluationInterval,

  /// The number of periods over which data is compared to the specified threshold. Required for traditional metric alarms.
  final pulumi.Input<int?>? evaluationPeriods,

  /// Configures the alarm to use a wall clock evaluation window instead of the default sliding window. Not supported for alarms that use `evaluationCriteria`. See `evaluationWindow` below.
  final pulumi.Input<MetricAlarmEvaluationWindow?>? evaluationWindow,

  /// The percentile statistic for the metric associated with the alarm. Specify a value between p0.0 and p100.
  final pulumi.Input<String?>? extendedStatistic,

  /// List of actions to execute when this alarm transitions into an INSUFFICIENT_DATA state from any other state. Each action is specified as an ARN.
  final pulumi.Input<List<dynamic>?>? insufficientDataActions,

  /// The name for the alarm's associated metric.
  /// See docs for [supported metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/CW_Support_For_AWS.html).
  final pulumi.Input<String?>? metricName,

  /// Enables you to create an alarm based on a metric math expression. You may specify at most 20.
  final pulumi.Input<List<MetricAlarmMetricQuery>?>? metricQueries,

  /// The descriptive name for the alarm. This name must be unique within the user's AWS account
  final pulumi.Input<String?>? name,

  /// The namespace for the alarm's associated metric. See docs for the [list of namespaces](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/aws-namespaces.html).
  /// See docs for [supported metrics](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/CW_Support_For_AWS.html).
  final pulumi.Input<String?>? namespace,

  /// List of actions to execute when this alarm transitions into an OK state from any other state. Each action is specified as an ARN.
  final pulumi.Input<List<dynamic>?>? okActions,

  /// The period in seconds over which the specified `statistic` is applied.
  /// Valid values are `10`, `20`, `30`, or any multiple of `60`.
  final pulumi.Input<int?>? period,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The statistic to apply to the alarm's associated metric.
  /// Either of the following is supported: `SampleCount`, `Average`, `Sum`, `Minimum`, `Maximum`
  final pulumi.Input<String?>? statistic,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// See [related part of AWS Docs](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_PutMetricAlarm.html)
  /// for details about valid values.
  ///
  /// &gt; **NOTE:**  If you specify at least one `metricQuery`, you may not specify a `metricName`, `namespace`, `period` or `statistic`. If you do not specify a `metricQuery`, you must specify each of these (although you may use `extendedStatistic` instead of `statistic`).
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The value against which the specified statistic is compared. This parameter is required for alarms based on static thresholds, but should not be used for alarms based on anomaly detection models.
  final pulumi.Input<double?>? threshold,

  /// If this is an alarm based on an anomaly detection model, make this value match the ID of the ANOMALY_DETECTION_BAND function.
  final pulumi.Input<String?>? thresholdMetricId,

  /// Sets how this alarm is to handle missing data points. The following values are supported: `missing`, `ignore`, `breaching` and `notBreaching`. Defaults to `missing`.
  final pulumi.Input<String?>? treatMissingData,

  /// The unit for the alarm's associated metric.
  final pulumi.Input<String?>? unit,

  /// Warm-up period that delays alarm evaluation after the alarm is created. During the warm-up period the alarm stays in `INSUFFICIENT_DATA` and does not perform alarm actions. See `warmUpConfiguration` below.
  final pulumi.Input<MetricAlarmWarmUpConfiguration?>? warmUpConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsEnabled': ?actionsEnabled,
      'alarmActions': ?alarmActions,
      'alarmDescription': ?alarmDescription,
      'arn': ?arn,
      'comparisonOperator': ?comparisonOperator,
      'datapointsToAlarm': ?datapointsToAlarm,
      'dimensions': ?dimensions,
      'evaluateLowSampleCountPercentiles': ?evaluateLowSampleCountPercentiles,
      'evaluationCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAlarmEvaluationCriteria,
            Map<String, dynamic>
          >(evaluationCriteria, (value) => value.toMap()),
      'evaluationInterval': ?evaluationInterval,
      'evaluationPeriods': ?evaluationPeriods,
      'evaluationWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAlarmEvaluationWindow,
            Map<String, dynamic>
          >(evaluationWindow, (value) => value.toMap()),
      'extendedStatistic': ?extendedStatistic,
      'insufficientDataActions': ?insufficientDataActions,
      'metricName': ?metricName,
      'metricQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricAlarmMetricQuery>,
            List<Map<String, dynamic>>
          >(
            metricQueries,
            (value) =>
                pulumi.Input.encodeList<
                  MetricAlarmMetricQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'namespace': ?namespace,
      'okActions': ?okActions,
      'period': ?period,
      'region': ?region,
      'statistic': ?statistic,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'threshold': ?threshold,
      'thresholdMetricId': ?thresholdMetricId,
      'treatMissingData': ?treatMissingData,
      'unit': ?unit,
      'warmUpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAlarmWarmUpConfiguration,
            Map<String, dynamic>
          >(warmUpConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsEnabled: pulumi.decodeOptionalInput(
        map['actionsEnabled'],
        pulumi.decodeBool,
      ),
      alarmActions: pulumi.decodeOptionalInput(
        map['alarmActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      alarmDescription: pulumi.decodeOptionalInput(
        map['alarmDescription'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      comparisonOperator: pulumi.decodeOptionalInput(
        map['comparisonOperator'],
        pulumi.decodeString,
      ),
      datapointsToAlarm: pulumi.decodeOptionalInput(
        map['datapointsToAlarm'],
        pulumi.decodeInt,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      evaluateLowSampleCountPercentiles: pulumi.decodeOptionalInput(
        map['evaluateLowSampleCountPercentiles'],
        pulumi.decodeString,
      ),
      evaluationCriteria: pulumi.decodeOptionalObjectInput(
        map['evaluationCriteria'],
        MetricAlarmEvaluationCriteria.fromMap,
      ),
      evaluationInterval: pulumi.decodeOptionalInput(
        map['evaluationInterval'],
        pulumi.decodeInt,
      ),
      evaluationPeriods: pulumi.decodeOptionalInput(
        map['evaluationPeriods'],
        pulumi.decodeInt,
      ),
      evaluationWindow: pulumi.decodeOptionalObjectInput(
        map['evaluationWindow'],
        MetricAlarmEvaluationWindow.fromMap,
      ),
      extendedStatistic: pulumi.decodeOptionalInput(
        map['extendedStatistic'],
        pulumi.decodeString,
      ),
      insufficientDataActions: pulumi.decodeOptionalInput(
        map['insufficientDataActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      metricQueries: pulumi.decodeOptionalInput(
        map['metricQueries'],
        (value) =>
            pulumi.decodeObjectList(value, MetricAlarmMetricQuery.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      okActions: pulumi.decodeOptionalInput(
        map['okActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statistic: pulumi.decodeOptionalInput(
        map['statistic'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeNumber,
      ),
      thresholdMetricId: pulumi.decodeOptionalInput(
        map['thresholdMetricId'],
        pulumi.decodeString,
      ),
      treatMissingData: pulumi.decodeOptionalInput(
        map['treatMissingData'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
      warmUpConfiguration: pulumi.decodeOptionalObjectInput(
        map['warmUpConfiguration'],
        MetricAlarmWarmUpConfiguration.fromMap,
      ),
    );
  }
}
