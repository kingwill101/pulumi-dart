// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step.dart';

class const PlanWorkflow({
  /// Steps in the workflow. See `workflow.step` Block for details.
  final pulumi.Input<List<PlanWorkflowStep>?>? steps,

  /// Description of the workflow.
  final pulumi.Input<String?>? workflowDescription,

  /// Action to perform. Valid values: `activate`, `deactivate`, `postRecovery`.
  required final pulumi.Input<String> workflowTargetAction,

  /// Target region for the workflow.
  final pulumi.Input<String?>? workflowTargetRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<PlanWorkflowStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'workflowDescription': ?workflowDescription,
      'workflowTargetAction': workflowTargetAction,
      'workflowTargetRegion': ?workflowTargetRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, PlanWorkflowStep.fromMap),
      ),
      workflowDescription: pulumi.decodeOptionalInput(
        map['workflowDescription'],
        pulumi.decodeString,
      ),
      workflowTargetAction: pulumi.decodeInput(
        map['workflowTargetAction'],
        pulumi.decodeString,
      ),
      workflowTargetRegion: pulumi.decodeOptionalInput(
        map['workflowTargetRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
