// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_workspace_manager_configuration_args_doc}
/// Arguments for getWorkspaceManagerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_workspace_manager_configuration_args_doc}
class const GetWorkspaceManagerConfigurationArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace manager configuration
  required final pulumi.Input<String> workspaceManagerConfigurationName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'workspaceManagerConfigurationName': workspaceManagerConfigurationName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceManagerConfigurationName: pulumi.decodeInput(
        map['workspaceManagerConfigurationName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
