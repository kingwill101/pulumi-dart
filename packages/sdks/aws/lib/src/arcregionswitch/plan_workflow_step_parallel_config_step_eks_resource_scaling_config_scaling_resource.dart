// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_eks_resource_scaling_config_scaling_resource_resource.dart';

class const PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResource({
  /// Kubernetes namespace.
  required final pulumi.Input<String> namespace,

  /// Resources to scale. See `resources` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResourceResource
    >?
  >?
  resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespace': namespace,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResourceResource
            >,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResourceResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepEksResourceScalingConfigScalingResourceResource
              .fromMap,
        ),
      ),
    );
  }
}
