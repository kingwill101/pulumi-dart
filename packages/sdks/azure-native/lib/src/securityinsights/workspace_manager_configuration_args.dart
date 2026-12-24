// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_workspace_manager_configuration_args_doc}
/// The set of arguments for WorkspaceManagerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_workspace_manager_configuration_args_doc}
class const WorkspaceManagerConfigurationArgs({
  /// The current mode of the workspace manager configuration
  required final pulumi.Input<dynamic> mode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace manager configuration
  final pulumi.Input<String?>? workspaceManagerConfigurationName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'resourceGroupName': resourceGroupName,
      'workspaceManagerConfigurationName': ?workspaceManagerConfigurationName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceManagerConfigurationName: pulumi.decodeOptionalInput(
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
