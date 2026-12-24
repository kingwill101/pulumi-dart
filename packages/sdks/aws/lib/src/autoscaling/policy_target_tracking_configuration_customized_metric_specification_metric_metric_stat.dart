// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_configuration_customized_metric_specification_metric_metric_stat_metric.dart';

class const PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStat({
  /// Structure that defines the CloudWatch metric to return, including the metric name, namespace, and dimensions.
  required final pulumi.Input<
    PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetric
  >
  metric,

  /// The period of the metric in seconds.
  final pulumi.Input<int?>? period,

  /// Statistic of the metrics to return.
  required final pulumi.Input<String> stat,

  /// Unit of the metrics to return.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          pulumi.Input.mapInputValue<
            PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetric,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'period': ?period,
      'stat': stat,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeObjectInput(
        map['metric'],
        PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetric
            .fromMap,
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeInt),
      stat: pulumi.decodeInput(map['stat'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
