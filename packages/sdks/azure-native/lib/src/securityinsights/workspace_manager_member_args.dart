// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_workspace_manager_member_args_doc}
/// The set of arguments for WorkspaceManagerMember.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_workspace_manager_member_args_doc}
class const WorkspaceManagerMemberArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Fully qualified resource ID of the target Sentinel workspace joining the given Sentinel workspace manager
  required final pulumi.Input<String> targetWorkspaceResourceId,

  /// Tenant id of the target Sentinel workspace joining the given Sentinel workspace manager
  required final pulumi.Input<String> targetWorkspaceTenantId,

  /// The name of the workspace manager member
  final pulumi.Input<String?>? workspaceManagerMemberName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'targetWorkspaceResourceId': targetWorkspaceResourceId,
      'targetWorkspaceTenantId': targetWorkspaceTenantId,
      'workspaceManagerMemberName': ?workspaceManagerMemberName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetWorkspaceResourceId: pulumi.decodeInput(
        map['targetWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      targetWorkspaceTenantId: pulumi.decodeInput(
        map['targetWorkspaceTenantId'],
        pulumi.decodeString,
      ),
      workspaceManagerMemberName: pulumi.decodeOptionalInput(
        map['workspaceManagerMemberName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
