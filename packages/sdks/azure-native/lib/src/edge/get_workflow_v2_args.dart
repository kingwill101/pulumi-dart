// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_workflow_v2_args_doc}
/// Arguments for getWorkflowV2.
/// {@endtemplate}
/// {@macro pulumi_edge_get_workflow_v2_args_doc}
class const GetWorkflowV2Args({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the workflow
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
