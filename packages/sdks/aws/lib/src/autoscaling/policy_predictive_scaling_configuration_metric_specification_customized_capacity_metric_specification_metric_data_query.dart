// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_configuration_metric_specification_customized_capacity_metric_specification_metric_data_query_metric_stat.dart';

class const PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQuery({
  /// Math expression used on the returned metric. You must specify either `expression` or `metricStat`, but not both.
  final pulumi.Input<String?>? expression,

  /// Short name for the metric used in predictive scaling policy.
  required final pulumi.Input<String> id,

  /// Human-readable label for this metric or expression.
  final pulumi.Input<String?>? label,

  /// Structure that defines CloudWatch metric to be used in predictive scaling policy. You must specify either `expression` or `metricStat`, but not both.
  final pulumi.Input<
    PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStat?
  >?
  metricStat,

  /// Boolean that indicates whether to return the timestamps and raw data values of this metric, the default is true
  final pulumi.Input<bool?>? returnData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': ?expression,
      'id': id,
      'label': ?label,
      'metricStat':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStat,
            Map<String, dynamic>
          >(metricStat, (value) => value.toMap()),
      'returnData': ?returnData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      metricStat: pulumi.decodeOptionalObjectInput(
        map['metricStat'],
        PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStat
            .fromMap,
      ),
      returnData: pulumi.decodeOptionalInput(
        map['returnData'],
        pulumi.decodeBool,
      ),
    );
  }
}
