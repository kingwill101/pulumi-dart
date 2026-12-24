// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_arc_routing_control_config_region_and_routing_control_routing_control.dart';

class const PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControl({
  /// AWS region.
  required final pulumi.Input<String> region,

  /// Routing controls. See `routingControl` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControlRoutingControl
    >?
  >?
  routingControls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
      'routingControls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControlRoutingControl
            >,
            List<Map<String, dynamic>>
          >(
            routingControls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControlRoutingControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      routingControls: pulumi.decodeOptionalInput(
        map['routingControls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControlRoutingControl
              .fromMap,
        ),
      ),
    );
  }
}
