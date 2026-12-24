// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_workspace_manager_assignment_args_doc}
/// Arguments for getWorkspaceManagerAssignment.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_workspace_manager_assignment_args_doc}
class const GetWorkspaceManagerAssignmentArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace manager assignment
  required final pulumi.Input<String> workspaceManagerAssignmentName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'workspaceManagerAssignmentName': workspaceManagerAssignmentName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceManagerAssignmentName: pulumi.decodeInput(
        map['workspaceManagerAssignmentName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
