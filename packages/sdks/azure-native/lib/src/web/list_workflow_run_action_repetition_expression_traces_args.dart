// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_workflow_run_action_repetition_expression_traces_args_doc}
/// Arguments for listWorkflowRunActionRepetitionExpressionTraces.
/// {@endtemplate}
/// {@macro pulumi_web_list_workflow_run_action_repetition_expression_traces_args_doc}
class const ListWorkflowRunActionRepetitionExpressionTracesArgs({
  /// The workflow action name.
  required final pulumi.Input<String> actionName,

  /// Site name.
  required final pulumi.Input<String> name,

  /// The workflow repetition.
  required final pulumi.Input<String> repetitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow run name.
  required final pulumi.Input<String> runName,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'name': name,
      'repetitionName': repetitionName,
      'resourceGroupName': resourceGroupName,
      'runName': runName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      repetitionName: pulumi.decodeInput(
        map['repetitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runName: pulumi.decodeInput(map['runName'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
