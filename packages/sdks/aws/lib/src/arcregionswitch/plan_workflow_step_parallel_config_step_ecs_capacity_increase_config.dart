// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_ecs_capacity_increase_config_service.dart';
import 'plan_workflow_step_parallel_config_step_ecs_capacity_increase_config_ungraceful.dart';

class const PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfig({
  /// Capacity monitoring approach. Valid values: `sampledMaxInLast24Hours`, `containerInsightsMaxInLast24Hours`.
  required final pulumi.Input<String> capacityMonitoringApproach,

  /// ECS service configuration. See `service` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigService>?
  >?
  services,

  /// Target capacity percentage.
  final pulumi.Input<int?>? targetPercent,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.ecs_capacity_increase_config.ungraceful` Block for details.
  final pulumi.Input<
    PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigUngraceful?
  >?
  ungraceful,

  /// Whether the step waits for tasks to be healthy in the service's ELB target groups before completing. Valid values: `enabled`, `disabled`.
  final pulumi.Input<String?>? waitElbTargetGroupHealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityMonitoringApproach': capacityMonitoringApproach,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigService
            >,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetPercent': ?targetPercent,
      'timeoutMinutes': ?timeoutMinutes,
      'ungraceful':
          ?pulumi.Input.mapOptionalInputValue<
            PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigUngraceful,
            Map<String, dynamic>
          >(ungraceful, (value) => value.toMap()),
      'waitElbTargetGroupHealthy': ?waitElbTargetGroupHealthy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityMonitoringApproach: pulumi.decodeInput(
        map['capacityMonitoringApproach'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigService
              .fromMap,
        ),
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
        PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigUngraceful
            .fromMap,
      ),
      waitElbTargetGroupHealthy: pulumi.decodeOptionalInput(
        map['waitElbTargetGroupHealthy'],
        pulumi.decodeString,
      ),
    );
  }
}
