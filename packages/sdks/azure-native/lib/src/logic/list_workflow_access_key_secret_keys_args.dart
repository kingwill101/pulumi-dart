// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_workflow_access_key_secret_keys_args_doc}
/// Arguments for listWorkflowAccessKeySecretKeys.
/// {@endtemplate}
/// {@macro pulumi_logic_list_workflow_access_key_secret_keys_args_doc}
class const ListWorkflowAccessKeySecretKeysArgs({
  /// The workflow access key name.
  required final pulumi.Input<String> accessKeyName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyName': accessKeyName,
      'resourceGroupName': resourceGroupName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyName: pulumi.decodeInput(
        map['accessKeyName'],
        pulumi.decodeString,
      ),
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
