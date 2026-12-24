// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_scaling_policy_configuration_customized_metric_specification_dimension.dart';
import 'policy_target_tracking_scaling_policy_configuration_customized_metric_specification_metric.dart';

class const PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecification({
  /// Dimensions of the metric. See `target_tracking_scaling_policy_configuration.customized_metric_specification.metrics.metric_stat.metric.dimensions` Block for details.
  final pulumi.Input<
    List<
      PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationDimension
    >?
  >?
  dimensions,
  final pulumi.Input<String?>? metricName,

  /// Metrics to include, as a metric data query. See `target_tracking_scaling_policy_configuration.customized_metric_specification.metrics` Block for details.
  final pulumi.Input<
    List<
      PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetric
    >?
  >?
  metrics,
  final pulumi.Input<String?>? namespace,

  /// Statistic of the metric. Valid values are `Average`, `Minimum`, `Maximum`, `SampleCount`, and `Sum`.
  final pulumi.Input<String?>? statistic,
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationDimension
            >,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': ?metricName,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetric
            >,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namespace': ?namespace,
      'statistic': ?statistic,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationDimension
              .fromMap,
        ),
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetric
              .fromMap,
        ),
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      statistic: pulumi.decodeOptionalInput(
        map['statistic'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
