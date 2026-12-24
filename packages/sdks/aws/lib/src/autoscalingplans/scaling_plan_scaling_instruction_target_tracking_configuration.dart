// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scaling_plan_scaling_instruction_target_tracking_configuration_customized_scaling_metric_specification.dart';
import 'scaling_plan_scaling_instruction_target_tracking_configuration_predefined_scaling_metric_specification.dart';

class const ScalingPlanScalingInstructionTargetTrackingConfiguration({
  /// Customized metric. You can specify either `customizedScalingMetricSpecification` or `predefinedScalingMetricSpecification`.
  /// More details can be found in the [AWS Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_CustomizedScalingMetricSpecification.html).
  final pulumi.Input<
    ScalingPlanScalingInstructionTargetTrackingConfigurationCustomizedScalingMetricSpecification?
  >?
  customizedScalingMetricSpecification,

  /// Boolean indicating whether scale in by the target tracking scaling policy is disabled. Defaults to `false`.
  final pulumi.Input<bool?>? disableScaleIn,

  /// Estimated time, in seconds, until a newly launched instance can contribute to the CloudWatch metrics.
  /// This value is used only if the resource is an Auto Scaling group.
  final pulumi.Input<int?>? estimatedInstanceWarmup,

  /// Predefined metric. You can specify either `predefinedScalingMetricSpecification` or `customizedScalingMetricSpecification`.
  /// More details can be found in the [AWS Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_PredefinedScalingMetricSpecification.html).
  final pulumi.Input<
    ScalingPlanScalingInstructionTargetTrackingConfigurationPredefinedScalingMetricSpecification?
  >?
  predefinedScalingMetricSpecification,

  /// Amount of time, in seconds, after a scale in activity completes before another scale in activity can start.
  /// This value is not used if the scalable resource is an Auto Scaling group.
  final pulumi.Input<int?>? scaleInCooldown,

  /// Amount of time, in seconds, after a scale-out activity completes before another scale-out activity can start.
  /// This value is not used if the scalable resource is an Auto Scaling group.
  final pulumi.Input<int?>? scaleOutCooldown,

  /// Target value for the metric.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizedScalingMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingPlanScalingInstructionTargetTrackingConfigurationCustomizedScalingMetricSpecification,
            Map<String, dynamic>
          >(customizedScalingMetricSpecification, (value) => value.toMap()),
      'disableScaleIn': ?disableScaleIn,
      'estimatedInstanceWarmup': ?estimatedInstanceWarmup,
      'predefinedScalingMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingPlanScalingInstructionTargetTrackingConfigurationPredefinedScalingMetricSpecification,
            Map<String, dynamic>
          >(predefinedScalingMetricSpecification, (value) => value.toMap()),
      'scaleInCooldown': ?scaleInCooldown,
      'scaleOutCooldown': ?scaleOutCooldown,
      'targetValue': targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizedScalingMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedScalingMetricSpecification'],
        ScalingPlanScalingInstructionTargetTrackingConfigurationCustomizedScalingMetricSpecification
            .fromMap,
      ),
      disableScaleIn: pulumi.decodeOptionalInput(
        map['disableScaleIn'],
        pulumi.decodeBool,
      ),
      estimatedInstanceWarmup: pulumi.decodeOptionalInput(
        map['estimatedInstanceWarmup'],
        pulumi.decodeInt,
      ),
      predefinedScalingMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedScalingMetricSpecification'],
        ScalingPlanScalingInstructionTargetTrackingConfigurationPredefinedScalingMetricSpecification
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
