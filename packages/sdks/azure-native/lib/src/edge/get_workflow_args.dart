// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_workflow_args_doc}
/// Arguments for getWorkflow.
/// {@endtemplate}
/// {@macro pulumi_edge_get_workflow_args_doc}
class const GetWorkflowArgs({
  /// The name of the Context.
  required final pulumi.Input<String> contextName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the workflow
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextName': contextName,
      'resourceGroupName': resourceGroupName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextName: pulumi.decodeInput(map['contextName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
