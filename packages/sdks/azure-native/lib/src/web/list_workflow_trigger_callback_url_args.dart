// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_workflow_trigger_callback_url_args_doc}
/// Arguments for listWorkflowTriggerCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_web_list_workflow_trigger_callback_url_args_doc}
class const ListWorkflowTriggerCallbackUrlArgs({
  /// Site name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow trigger name.
  required final pulumi.Input<String> triggerName,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'triggerName': triggerName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
