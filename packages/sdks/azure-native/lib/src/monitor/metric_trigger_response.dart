// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule_metric_dimension_response.dart';

/// The trigger that results in a scaling action.
class const MetricTriggerResponse({
  /// List of dimension conditions. For example: [{"DimensionName":"AppName","Operator":"Equals","Values":["App1"]},{"DimensionName":"Deployment","Operator":"Equals","Values":["default"]}].
  final pulumi.Input<List<ScaleRuleMetricDimensionResponse>?>? dimensions,

  /// a value indicating whether metric should divide per instance.
  final pulumi.Input<bool?>? dividePerInstance,

  /// the name of the metric that defines what the rule monitors.
  required final pulumi.Input<String> metricName,

  /// the namespace of the metric that defines what the rule monitors.
  final pulumi.Input<String?>? metricNamespace,

  /// the location of the resource the rule monitors.
  final pulumi.Input<String?>? metricResourceLocation,

  /// the resource identifier of the resource the rule monitors.
  required final pulumi.Input<String> metricResourceUri,

  /// the operator that is used to compare the metric data and the threshold.
  required final pulumi.Input<String> operator,

  /// the metric statistic type. How the metrics from multiple instances are combined.
  required final pulumi.Input<String> statistic,

  /// the threshold of the metric that triggers the scale action.
  required final pulumi.Input<double> threshold,

  /// time aggregation type. How the data that is collected should be combined over time. The default value is Average.
  required final pulumi.Input<String> timeAggregation,

  /// the granularity of metrics the rule monitors. Must be one of the predefined values returned from metric definitions for the metric. Must be between 12 hours and 1 minute.
  required final pulumi.Input<String> timeGrain,

  /// the range of time in which instance data is collected. This value must be greater than the delay in metric collection, which can vary from resource-to-resource. Must be between 12 hours and 5 minutes.
  required final pulumi.Input<String> timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleRuleMetricDimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleRuleMetricDimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dividePerInstance': ?dividePerInstance,
      'metricName': metricName,
      'metricNamespace': ?metricNamespace,
      'metricResourceLocation': ?metricResourceLocation,
      'metricResourceUri': metricResourceUri,
      'operator': operator,
      'statistic': statistic,
      'threshold': threshold,
      'timeAggregation': timeAggregation,
      'timeGrain': timeGrain,
      'timeWindow': timeWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          ScaleRuleMetricDimensionResponse.fromMap,
        ),
      ),
      dividePerInstance: pulumi.decodeOptionalInput(
        map['dividePerInstance'],
        pulumi.decodeBool,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeOptionalInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      metricResourceLocation: pulumi.decodeOptionalInput(
        map['metricResourceLocation'],
        pulumi.decodeString,
      ),
      metricResourceUri: pulumi.decodeInput(
        map['metricResourceUri'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      statistic: pulumi.decodeInput(map['statistic'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      timeAggregation: pulumi.decodeInput(
        map['timeAggregation'],
        pulumi.decodeString,
      ),
      timeGrain: pulumi.decodeInput(map['timeGrain'], pulumi.decodeString),
      timeWindow: pulumi.decodeInput(map['timeWindow'], pulumi.decodeString),
    );
  }
}
