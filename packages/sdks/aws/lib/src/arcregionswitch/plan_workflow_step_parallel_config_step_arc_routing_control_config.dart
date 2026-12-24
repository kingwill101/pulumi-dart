// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_arc_routing_control_config_region_and_routing_control.dart';

class const PlanWorkflowStepParallelConfigStepArcRoutingControlConfig({
  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Regions and their routing controls. See `regionAndRoutingControls` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControl
    >?
  >?
  regionAndRoutingControls,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'regionAndRoutingControls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControl
            >,
            List<Map<String, dynamic>>
          >(
            regionAndRoutingControls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      regionAndRoutingControls: pulumi.decodeOptionalInput(
        map['regionAndRoutingControls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControl
              .fromMap,
        ),
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
