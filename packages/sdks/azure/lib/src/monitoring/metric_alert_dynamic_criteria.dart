// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alert_dynamic_criteria_dimension.dart';

class const MetricAlertDynamicCriteria({
  /// The statistic that runs over the metric values. Possible values are `Average`, `Count`, `Minimum`, `Maximum` and `Total`.
  required final pulumi.Input<String> aggregation,

  /// The extent of deviation required to trigger an alert. Possible values are `Low`, `Medium` and `High`.
  required final pulumi.Input<String> alertSensitivity,

  /// One or more `dimension` blocks as defined below.
  final pulumi.Input<List<MetricAlertDynamicCriteriaDimension>?>? dimensions,

  /// The number of violations to trigger an alert. Should be smaller or equal to `evaluationTotalCount`. Defaults to `4`.
  final pulumi.Input<int?>? evaluationFailureCount,

  /// The number of aggregated lookback points. The lookback time window is calculated based on the aggregation granularity (`windowSize`) and the selected number of aggregated points. Defaults to `4`.
  final pulumi.Input<int?>? evaluationTotalCount,

  /// The [ISO8601](https://en.wikipedia.org/wiki/ISO_8601) date from which to start learning the metric historical data and calculate the dynamic thresholds.
  final pulumi.Input<String?>? ignoreDataBefore,

  /// One of the metric names to be monitored.
  required final pulumi.Input<String> metricName,

  /// One of the metric namespaces to be monitored.
  required final pulumi.Input<String> metricNamespace,

  /// The criteria operator. Possible values are `LessThan`, `GreaterThan` and `GreaterOrLessThan`.
  required final pulumi.Input<String> operator,

  /// Skip the metric validation to allow creating an alert rule on a custom metric that isn't yet emitted?
  final pulumi.Input<bool?>? skipMetricValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation': aggregation,
      'alertSensitivity': alertSensitivity,
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricAlertDynamicCriteriaDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  MetricAlertDynamicCriteriaDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evaluationFailureCount': ?evaluationFailureCount,
      'evaluationTotalCount': ?evaluationTotalCount,
      'ignoreDataBefore': ?ignoreDataBefore,
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'operator': operator,
      'skipMetricValidation': ?skipMetricValidation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeInput(map['aggregation'], pulumi.decodeString),
      alertSensitivity: pulumi.decodeInput(
        map['alertSensitivity'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          MetricAlertDynamicCriteriaDimension.fromMap,
        ),
      ),
      evaluationFailureCount: pulumi.decodeOptionalInput(
        map['evaluationFailureCount'],
        pulumi.decodeInt,
      ),
      evaluationTotalCount: pulumi.decodeOptionalInput(
        map['evaluationTotalCount'],
        pulumi.decodeInt,
      ),
      ignoreDataBefore: pulumi.decodeOptionalInput(
        map['ignoreDataBefore'],
        pulumi.decodeString,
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
    );
  }
}
