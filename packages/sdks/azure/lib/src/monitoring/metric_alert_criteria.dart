// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alert_criteria_dimension.dart';

class const MetricAlertCriteria({
  /// The statistic that runs over the metric values. Possible values are `Average`, `Count`, `Minimum`, `Maximum` and `Total`.
  required final pulumi.Input<String> aggregation,

  /// One or more `dimension` blocks as defined below.
  final pulumi.Input<List<MetricAlertCriteriaDimension>?>? dimensions,

  /// One of the metric names to be monitored.
  required final pulumi.Input<String> metricName,

  /// One of the metric namespaces to be monitored.
  required final pulumi.Input<String> metricNamespace,

  /// The criteria operator. Possible values are `Equals`, `GreaterThan`, `GreaterThanOrEqual`, `LessThan` and `LessThanOrEqual`.
  required final pulumi.Input<String> operator,

  /// Skip the metric validation to allow creating an alert rule on a custom metric that isn't yet emitted? Defaults to `false`.
  final pulumi.Input<bool?>? skipMetricValidation,

  /// The criteria threshold value that activates the alert.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation': aggregation,
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricAlertCriteriaDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  MetricAlertCriteriaDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'operator': operator,
      'skipMetricValidation': ?skipMetricValidation,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeInput(map['aggregation'], pulumi.decodeString),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          MetricAlertCriteriaDimension.fromMap,
        ),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      skipMetricValidation: pulumi.decodeOptionalInput(
        map['skipMetricValidation'],
        pulumi.decodeBool,
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
    );
  }
}
