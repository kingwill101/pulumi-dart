// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_autoscaling_config_asymmetric_autoscaling_option_override_autoscaling_limit.dart';

class const GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverride({
  /// A nested object resource.
  required final pulumi.Input<
    List<
      GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrideAutoscalingLimit
    >
  >
  autoscalingLimits,

  /// The target high priority cpu utilization percentage that the autoscaler
  /// should be trying to achieve for this replica.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  required final pulumi.Input<int>
  autoscalingTargetHighPriorityCpuUtilizationPercent,

  /// The target total cpu utilization percentage that the autoscaler
  /// should be trying to achieve for this replica.
  /// This number is on a scale from 0 (no utilization) to 100 (full utilization).
  required final pulumi.Input<int> autoscalingTargetTotalCpuUtilizationPercent,

  /// If true, disables high priority CPU autoscaling for this replica and ignores
  /// highPriorityCpuUtilizationPercent in the top-level autoscaling configuration.
  required final pulumi.Input<bool> disableHighPriorityCpuAutoscaling,

  /// If true, disables total CPU autoscaling for this replica and ignores
  /// totalCpuUtilizationPercent in the top-level autoscaling configuration.
  required final pulumi.Input<bool> disableTotalCpuAutoscaling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingLimits':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrideAutoscalingLimit
            >,
            List<Map<String, dynamic>>
          >(
            autoscalingLimits,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrideAutoscalingLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscalingTargetHighPriorityCpuUtilizationPercent':
          autoscalingTargetHighPriorityCpuUtilizationPercent,
      'autoscalingTargetTotalCpuUtilizationPercent':
          autoscalingTargetTotalCpuUtilizationPercent,
      'disableHighPriorityCpuAutoscaling': disableHighPriorityCpuAutoscaling,
      'disableTotalCpuAutoscaling': disableTotalCpuAutoscaling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingLimits: pulumi.decodeInput(
        map['autoscalingLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrideAutoscalingLimit
              .fromMap,
        ),
      ),
      autoscalingTargetHighPriorityCpuUtilizationPercent: pulumi.decodeInput(
        map['autoscalingTargetHighPriorityCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
      autoscalingTargetTotalCpuUtilizationPercent: pulumi.decodeInput(
        map['autoscalingTargetTotalCpuUtilizationPercent'],
        pulumi.decodeInt,
      ),
      disableHighPriorityCpuAutoscaling: pulumi.decodeInput(
        map['disableHighPriorityCpuAutoscaling'],
        pulumi.decodeBool,
      ),
      disableTotalCpuAutoscaling: pulumi.decodeInput(
        map['disableTotalCpuAutoscaling'],
        pulumi.decodeBool,
      ),
    );
  }
}
