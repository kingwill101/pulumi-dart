// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step.dart';

class const PlanWorkflowStepParallelConfig({
  /// Steps to execute in parallel. See `workflow.step.parallel_config.step` Block for details. The parallel step schema matches `workflow.step` Block but does not support `parallelConfig` to prevent infinite nesting.
  final pulumi.Input<List<PlanWorkflowStepParallelConfigStep>?>? steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepParallelConfigStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStep.fromMap,
        ),
      ),
    );
  }
}
