// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_get_workspace_shared_keys_args_doc}
/// Arguments for getWorkspaceSharedKeys.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_get_workspace_shared_keys_args_doc}
class const GetWorkspaceSharedKeysArgs({
  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Log Analytics Workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
