// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_scaling_policy_configuration_customized_metric_specification_metric_metric_stat.dart';

class const PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetric({
  final pulumi.Input<String?>? expression,
  required final pulumi.Input<String> id,
  final pulumi.Input<String?>? label,
  final pulumi.Input<
    PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStat?
  >?
  metricStat,
  final pulumi.Input<bool?>? returnData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': ?expression,
      'id': id,
      'label': ?label,
      'metricStat':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStat,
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
        PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecificationMetricMetricStat
            .fromMap,
      ),
      returnData: pulumi.decodeOptionalInput(
        map['returnData'],
        pulumi.decodeBool,
      ),
    );
  }
}
