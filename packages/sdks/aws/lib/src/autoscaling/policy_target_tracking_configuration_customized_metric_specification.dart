// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_configuration_customized_metric_specification_metric.dart';
import 'policy_target_tracking_configuration_customized_metric_specification_metric_dimension.dart';

class const PolicyTargetTrackingConfigurationCustomizedMetricSpecification({
  /// Dimensions of the metric.
  final pulumi.Input<
    List<
      PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricDimension
    >?
  >?
  metricDimensions,

  /// Name of the metric.
  final pulumi.Input<String?>? metricName,

  /// Metrics to include, as a metric data query.
  final pulumi.Input<
    List<PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetric>?
  >?
  metrics,

  /// Namespace of the metric.
  final pulumi.Input<String?>? namespace,

  /// The period of the metric in seconds.
  final pulumi.Input<int?>? period,

  /// Statistic of the metric.
  final pulumi.Input<String?>? statistic,

  /// Unit of the metric.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricDimension
            >,
            List<Map<String, dynamic>>
          >(
            metricDimensions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': ?metricName,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetric
            >,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namespace': ?namespace,
      'period': ?period,
      'statistic': ?statistic,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDimensions: pulumi.decodeOptionalInput(
        map['metricDimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricDimension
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
          PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetric
              .fromMap,
        ),
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeInt),
      statistic: pulumi.decodeOptionalInput(
        map['statistic'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
