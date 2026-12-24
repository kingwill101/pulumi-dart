// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_scaling_policy_configuration_customized_metric_specification_metric_metric_stat_metric.dart';

class const PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStat({
  required final pulumi.Input<
    PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStatMetric
  >
  metric,
  required final pulumi.Input<String> stat,
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          pulumi.Input.mapInputValue<
            PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStatMetric,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'stat': stat,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeObjectInput(
        map['metric'],
        PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStatMetric
            .fromMap,
      ),
      stat: pulumi.decodeInput(map['stat'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
