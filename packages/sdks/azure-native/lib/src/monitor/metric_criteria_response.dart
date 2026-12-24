// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_dimension_response.dart';

/// Criterion to filter metrics.
class const MetricCriteriaResponse({
  /// Specifies the type of threshold criteria
  /// Expected value is 'StaticThresholdCriterion'.
  required final pulumi.Input<String> criterionType,

  /// List of dimension conditions.
  final pulumi.Input<List<MetricDimensionResponse>?>? dimensions,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  final pulumi.Input<String?>? metricNamespace,

  /// Name of the criteria.
  required final pulumi.Input<String> name,

  /// the criteria operator.
  required final pulumi.Input<String> operator,

  /// Allows creating an alert rule on a custom metric that isn't yet emitted, by causing the metric validation to be skipped.
  final pulumi.Input<bool?>? skipMetricValidation,

  /// the criteria threshold value that activates the alert.
  required final pulumi.Input<double> threshold,

  /// the criteria time aggregation types.
  required final pulumi.Input<String> timeAggregation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'metricName': metricName,
      'metricNamespace': ?metricNamespace,
      'name': name,
      'operator': operator,
      'skipMetricValidation': ?skipMetricValidation,
      'threshold': threshold,
      'timeAggregation': timeAggregation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criterionType: pulumi.decodeInput(
        map['criterionType'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) =>
            pulumi.decodeObjectList(value, MetricDimensionResponse.fromMap),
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
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      timeAggregation: pulumi.decodeInput(
        map['timeAggregation'],
        pulumi.decodeString,
      ),
    );
  }
}
