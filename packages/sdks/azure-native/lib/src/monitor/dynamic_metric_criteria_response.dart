// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_threshold_failing_periods_response.dart';
import 'metric_dimension_response.dart';

/// Criterion for dynamic threshold.
class const DynamicMetricCriteriaResponse({
  /// The extent of deviation required to trigger an alert. This will affect how tight the threshold is to the metric series pattern.
  required final pulumi.Input<String> alertSensitivity,

  /// Specifies the type of threshold criteria
  /// Expected value is 'DynamicThresholdCriterion'.
  required final pulumi.Input<String> criterionType,

  /// List of dimension conditions.
  final pulumi.Input<List<MetricDimensionResponse>?>? dimensions,

  /// The minimum number of violations required within the selected lookback time window required to raise an alert.
  required final pulumi.Input<DynamicThresholdFailingPeriodsResponse>
  failingPeriods,

  /// Use this option to set the date from which to start learning the metric historical data and calculate the dynamic thresholds (in ISO8601 format)
  final pulumi.Input<String?>? ignoreDataBefore,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  final pulumi.Input<String?>? metricNamespace,

  /// Name of the criteria.
  required final pulumi.Input<String> name,

  /// The operator used to compare the metric value against the threshold.
  required final pulumi.Input<String> operator,

  /// Allows creating an alert rule on a custom metric that isn't yet emitted, by causing the metric validation to be skipped.
  final pulumi.Input<bool?>? skipMetricValidation,

  /// the criteria time aggregation types.
  required final pulumi.Input<String> timeAggregation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertSensitivity': alertSensitivity,
      'criterionType': criterionType,
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  MetricDimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failingPeriods':
          pulumi.Input.mapInputValue<
            DynamicThresholdFailingPeriodsResponse,
            Map<String, dynamic>
          >(failingPeriods, (value) => value.toMap()),
      'ignoreDataBefore': ?ignoreDataBefore,
      'metricName': metricName,
      'metricNamespace': ?metricNamespace,
      'name': name,
      'operator': operator,
      'skipMetricValidation': ?skipMetricValidation,
      'timeAggregation': timeAggregation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertSensitivity: pulumi.decodeInput(
        map['alertSensitivity'],
        pulumi.decodeString,
      ),
      criterionType: pulumi.decodeInput(
        map['criterionType'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) =>
            pulumi.decodeObjectList(value, MetricDimensionResponse.fromMap),
      ),
      failingPeriods: pulumi.decodeObjectInput(
        map['failingPeriods'],
        DynamicThresholdFailingPeriodsResponse.fromMap,
      ),
      ignoreDataBefore: pulumi.decodeOptionalInput(
        map['ignoreDataBefore'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeOptionalInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      skipMetricValidation: pulumi.decodeOptionalInput(
        map['skipMetricValidation'],
        pulumi.decodeBool,
      ),
      timeAggregation: pulumi.decodeInput(
        map['timeAggregation'],
        pulumi.decodeString,
      ),
    );
  }
}
