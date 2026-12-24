// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_ec2_asg_capacity_increase_config_asg.dart';
import 'plan_workflow_step_ec2_asg_capacity_increase_config_ungraceful.dart';

class const PlanWorkflowStepEc2AsgCapacityIncreaseConfig({
  /// Auto Scaling group configuration. See `asg` Block for details.
  final pulumi.Input<List<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg>?>?
  asgs,

  /// Capacity monitoring approach. Valid values: `sampledMaxInLast24Hours`, `autoscalingMaxInLast24Hours`.
  required final pulumi.Input<String> capacityMonitoringApproach,

  /// Target capacity percentage.
  final pulumi.Input<int?>? targetPercent,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.ec2_asg_capacity_increase_config.ungraceful` Block for details.
  final pulumi.Input<PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful?>?
  ungraceful,

  /// Whether the step waits for instances to be healthy in the Auto Scaling group's ELB target groups before completing. Valid values: `enabled`, `disabled`.
  final pulumi.Input<String?>? waitElbTargetGroupHealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asgs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg>,
            List<Map<String, dynamic>>
          >(
            asgs,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'capacityMonitoringApproach': capacityMonitoringApproach,
      'targetPercent': ?targetPercent,
      'timeoutMinutes': ?timeoutMinutes,
      'ungraceful':
          ?pulumi.Input.mapOptionalInputValue<
            PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful,
            Map<String, dynamic>
          >(ungraceful, (value) => value.toMap()),
      'waitElbTargetGroupHealthy': ?waitElbTargetGroupHealthy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asgs: pulumi.decodeOptionalInput(
        map['asgs'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepEc2AsgCapacityIncreaseConfigAsg.fromMap,
        ),
      ),
      capacityMonitoringApproach: pulumi.decodeInput(
        map['capacityMonitoringApproach'],
        pulumi.decodeString,
      ),
      targetPercent: pulumi.decodeOptionalInput(
        map['targetPercent'],
        pulumi.decodeInt,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungraceful: pulumi.decodeOptionalObjectInput(
        map['ungraceful'],
        PlanWorkflowStepEc2AsgCapacityIncreaseConfigUngraceful.fromMap,
      ),
      waitElbTargetGroupHealthy: pulumi.decodeOptionalInput(
        map['waitElbTargetGroupHealthy'],
        pulumi.decodeString,
      ),
    );
  }
}
