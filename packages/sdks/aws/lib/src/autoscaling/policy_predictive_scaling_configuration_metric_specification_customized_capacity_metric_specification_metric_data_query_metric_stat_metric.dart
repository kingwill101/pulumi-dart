// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_configuration_metric_specification_customized_capacity_metric_specification_metric_data_query_metric_stat_metric_dimension.dart';

class const PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStatMetric({
  /// Dimensions of the metric.
  final pulumi.Input<
    List<
      PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStatMetricDimension
    >?
  >?
  dimensions,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStatMetricDimension
            >,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStatMetricDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyPredictiveScalingConfigurationMetricSpecificationCustomizedCapacityMetricSpecificationMetricDataQueryMetricStatMetricDimension
              .fromMap,
        ),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
