// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_autoscaling_config_asymmetric_autoscaling_option_overrides_autoscaling_limits.dart';

class const InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrides({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverridesAutoscalingLimits?
  >?
  autoscalingLimits,

  /// The target high priority cpu utilization percentage that the autoscaler
  /// should be trying to achieve for this replica.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  final pulumi.Input<int?>? autoscalingTargetHighPriorityCpuUtilizationPercent,

  /// The target total cpu utilization percentage that the autoscaler
  /// should be trying to achieve for this replica.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  final pulumi.Input<int?>? autoscalingTargetTotalCpuUtilizationPercent,

  /// If true, disables high priority CPU autoscaling for this replica and ignores
  /// highPriorityCpuUtilizationPercent in the top-level autoscaling configuration.
  final pulumi.Input<bool?>? disableHighPriorityCpuAutoscaling,

  /// If true, disables total CPU autoscaling for this replica and ignores
  /// totalCpuUtilizationPercent in the top-level autoscaling configuration.
  final pulumi.Input<bool?>? disableTotalCpuAutoscaling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingLimits':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverridesAutoscalingLimits,
            Map<String, dynamic>
          >(autoscalingLimits, (value) => value.toMap()),
      'autoscalingTargetHighPriorityCpuUtilizationPercent':
          ?autoscalingTargetHighPriorityCpuUtilizationPercent,
      'autoscalingTargetTotalCpuUtilizationPercent':
          ?autoscalingTargetTotalCpuUtilizationPercent,
      'disableHighPriorityCpuAutoscaling': ?disableHighPriorityCpuAutoscaling,
      'disableTotalCpuAutoscaling': ?disableTotalCpuAutoscaling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingLimits: pulumi.decodeOptionalObjectInput(
        map['autoscalingLimits'],
        InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverridesAutoscalingLimits
            .fromMap,
      ),
      autoscalingTargetHighPriorityCpuUtilizationPercent: pulumi
          .decodeOptionalInput(
            map['autoscalingTargetHighPriorityCpuUtilizationPercent'],
            pulumi.decodeInt,
          ),
      autoscalingTargetTotalCpuUtilizationPercent: pulumi.decodeOptionalInput(
        map['autoscalingTargetTotalCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
      disableHighPriorityCpuAutoscaling: pulumi.decodeOptionalInput(
        map['disableHighPriorityCpuAutoscaling'],
        pulumi.decodeBool,
      ),
      disableTotalCpuAutoscaling: pulumi.decodeOptionalInput(
        map['disableTotalCpuAutoscaling'],
        pulumi.decodeBool,
      ),
    );
  }
}
