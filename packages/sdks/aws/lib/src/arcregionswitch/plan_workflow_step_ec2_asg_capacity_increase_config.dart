// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'plan_workflow_step_ec2_asg_capacity_increase_config_asg.dart';
import 'plan_workflow_step_ec2_asg_capacity_increase_config_ungraceful.dart';

class PlanWorkflowStepEc2AsgCapacityIncreaseConfig {
  /// Auto Scaling group configuration. See `asg` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg>?>? asgs;
  /// Capacity monitoring approach. Valid values: `sampledMaxInLast24Hours`, `autoscalingMaxInLast24Hours`.
  final pulumi.Input<String> capacityMonitoringApproach;
  /// Target capacity percentage.
  final pulumi.Input<int?>? targetPercent;
  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes;
  /// Ungraceful behavior configuration. See `workflow.step.ec2_asg_capacity_increase_config.ungraceful` Block for details.
  final pulumi.Input<PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful?>? ungraceful;
  /// Whether the step waits for instances to be healthy in the Auto Scaling group's ELB target groups before completing. Valid values: `enabled`, `disabled`.
  final pulumi.Input<String?>? waitElbTargetGroupHealthy;

  /// Creates a new [PlanWorkflowStepEc2AsgCapacityIncreaseConfig].
  /// [asgs] Auto Scaling group configuration. See `asg` Block for details.
  /// [capacityMonitoringApproach] Capacity monitoring approach. Valid values: `sampledMaxInLast24Hours`, `autoscalingMaxInLast24Hours`.
  /// [targetPercent] Target capacity percentage.
  /// [timeoutMinutes] Timeout in minutes.
  /// [ungraceful] Ungraceful behavior configuration. See `workflow.step.ec2_asg_capacity_increase_config.ungraceful` Block for details.
  /// [waitElbTargetGroupHealthy] Whether the step waits for instances to be healthy in the Auto Scaling group's ELB target groups before completing. Valid values: `enabled`, `disabled`.
  const PlanWorkflowStepEc2AsgCapacityIncreaseConfig({
    this.asgs,
    required this.capacityMonitoringApproach,
    this.targetPercent,
    this.timeoutMinutes,
    this.ungraceful,
    this.waitElbTargetGroupHealthy,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asgs': ?pulumi.Input.mapOptionalInputValue<List<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg>, List<Map<String, dynamic>>>(asgs, (value) => pulumi.Input.encodeList<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg, Map<String, dynamic>>(value, (value) => value.toMap())),
      'capacityMonitoringApproach': capacityMonitoringApproach,
      'targetPercent': ?targetPercent,
      'timeoutMinutes': ?timeoutMinutes,
      'ungraceful': ?pulumi.Input.mapOptionalInputValue<PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful, Map<String, dynamic>>(ungraceful, (value) => value.toMap()),
      'waitElbTargetGroupHealthy': ?waitElbTargetGroupHealthy,
    };
  }

  factory PlanWorkflowStepEc2AsgCapacityIncreaseConfig.fromMap(Map<String, dynamic> map) {
    return PlanWorkflowStepEc2AsgCapacityIncreaseConfig(
      asgs: (() { final guardedValue = map['asgs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg>(guardedValue, (value) => PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg.fromMap((value as Map).cast<String, dynamic>()))); })(),
      capacityMonitoringApproach: pulumi.Input.fromValue(map['capacityMonitoringApproach'] as String),
      targetPercent: (() { final guardedValue = map['targetPercent']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      timeoutMinutes: (() { final guardedValue = map['timeoutMinutes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      ungraceful: (() { final guardedValue = map['ungraceful']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      waitElbTargetGroupHealthy: (() { final guardedValue = map['waitElbTargetGroupHealthy']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
