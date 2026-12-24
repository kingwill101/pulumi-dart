// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_scaling_policy_configuration_customized_metric_specification.dart';
import 'policy_target_tracking_scaling_policy_configuration_predefined_metric_specification.dart';

class const PolicyTargetTrackingScalingPolicyConfiguration({
  /// Custom CloudWatch metric. See the [AWS Customized Metric Specification](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CustomizedMetricSpecification.html) documentation. See `target_tracking_scaling_policy_configuration.customized_metric_specification` Block for details.
  final pulumi.Input<
    PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecification?
  >?
  customizedMetricSpecification,

  /// Whether scale in by the target tracking policy is disabled. If `true`, scale in is disabled and the target tracking policy does not remove capacity from the scalable resource. Otherwise, scale in is enabled and the target tracking policy can remove capacity from the scalable resource. Defaults to `false`.
  final pulumi.Input<bool?>? disableScaleIn,

  /// Predefined metric. See `target_tracking_scaling_policy_configuration.predefined_metric_specification` Block for details.
  final pulumi.Input<
    PolicyTargetTrackingScalingPolicyConfigurationPredefinedMetricSpecification?
  >?
  predefinedMetricSpecification,

  /// Amount of time, in seconds, after a scale in activity completes before another scale in activity can start.
  final pulumi.Input<int?>? scaleInCooldown,

  /// Amount of time, in seconds, after a scale out activity completes before another scale out activity can start.
  final pulumi.Input<int?>? scaleOutCooldown,

  /// Target value for the metric.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizedMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecification,
            Map<String, dynamic>
          >(customizedMetricSpecification, (value) => value.toMap()),
      'disableScaleIn': ?disableScaleIn,
      'predefinedMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTargetTrackingScalingPolicyConfigurationPredefinedMetricSpecification,
            Map<String, dynamic>
          >(predefinedMetricSpecification, (value) => value.toMap()),
      'scaleInCooldown': ?scaleInCooldown,
      'scaleOutCooldown': ?scaleOutCooldown,
      'targetValue': targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizedMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedMetricSpecification'],
        PolicyTargetTrackingScalingPolicyConfigurationCustomizedMetricSpecification
            .fromMap,
      ),
      disableScaleIn: pulumi.decodeOptionalInput(
        map['disableScaleIn'],
        pulumi.decodeBool,
      ),
      predefinedMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedMetricSpecification'],
        PolicyTargetTrackingScalingPolicyConfigurationPredefinedMetricSpecification
            .fromMap,
      ),
      scaleInCooldown: pulumi.decodeOptionalInput(
        map['scaleInCooldown'],
        pulumi.decodeInt,
      ),
      scaleOutCooldown: pulumi.decodeOptionalInput(
        map['scaleOutCooldown'],
        pulumi.decodeInt,
      ),
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeNumber),
    );
  }
}
