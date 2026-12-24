// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_setting_profile_rule_metric_trigger_dimension.dart';

class const AutoscaleSettingProfileRuleMetricTrigger({
  /// One or more `dimensions` block as defined below.
  final pulumi.Input<List<AutoscaleSettingProfileRuleMetricTriggerDimension>?>?
  dimensions,

  /// Whether to enable metric divide by instance count.
  final pulumi.Input<bool?>? divideByInstanceCount,

  /// The name of the metric that defines what the rule monitors, such as `Percentage CPU` for `Virtual Machine Scale Sets` and `CpuPercentage` for `App Service Plan`.
  ///
  /// &gt; **Note:** The allowed value of `metricName` highly depends on the targeting resource type, please visit [Supported metrics with Azure Monitor](https://docs.microsoft.com/azure/azure-monitor/platform/metrics-supported) for more details.
  required final pulumi.Input<String> metricName,

  /// The namespace of the metric that defines what the rule monitors, such as `microsoft.compute/virtualmachinescalesets` for `Virtual Machine Scale Sets`.
  final pulumi.Input<String?>? metricNamespace,

  /// The ID of the Resource which the Rule monitors.
  required final pulumi.Input<String> metricResourceId,

  /// Specifies the operator used to compare the metric data and threshold. Possible values are: `Equals`, `NotEquals`, `GreaterThan`, `GreaterThanOrEqual`, `LessThan`, `LessThanOrEqual`.
  required final pulumi.Input<String> operator,

  /// Specifies how the metrics from multiple instances are combined. Possible values are `Average`, `Max`, `Min` and `Sum`.
  required final pulumi.Input<String> statistic,

  /// Specifies the threshold of the metric that triggers the scale action.
  required final pulumi.Input<double> threshold,

  /// Specifies how the data that's collected should be combined over time. Possible values include `Average`, `Count`, `Maximum`, `Minimum`, `Last` and `Total`.
  required final pulumi.Input<String> timeAggregation,

  /// Specifies the granularity of metrics that the rule monitors, which must be one of the pre-defined values returned from the metric definitions for the metric. This value must be between 1 minute and 12 hours an be formatted as an ISO 8601 string.
  required final pulumi.Input<String> timeGrain,

  /// Specifies the time range for which data is collected, which must be greater than the delay in metric collection (which varies from resource to resource). This value must be between 5 minutes and 12 hours and be formatted as an ISO 8601 string.
  required final pulumi.Input<String> timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoscaleSettingProfileRuleMetricTriggerDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscaleSettingProfileRuleMetricTriggerDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'divideByInstanceCount': ?divideByInstanceCount,
      'metricName': metricName,
      'metricNamespace': ?metricNamespace,
      'metricResourceId': metricResourceId,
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
          AutoscaleSettingProfileRuleMetricTriggerDimension.fromMap,
        ),
      ),
      divideByInstanceCount: pulumi.decodeOptionalInput(
        map['divideByInstanceCount'],
        pulumi.decodeBool,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeOptionalInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      metricResourceId: pulumi.decodeInput(
        map['metricResourceId'],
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
