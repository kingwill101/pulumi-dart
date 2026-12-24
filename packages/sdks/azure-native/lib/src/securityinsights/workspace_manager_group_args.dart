// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_workspace_manager_group_args_doc}
/// The set of arguments for WorkspaceManagerGroup.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_workspace_manager_group_args_doc}
class const WorkspaceManagerGroupArgs({
  /// The description of the workspace manager group
  final pulumi.Input<String?>? description,

  /// The display name of the workspace manager group
  required final pulumi.Input<String> displayName,

  /// The names of the workspace manager members participating in this group.
  required final pulumi.Input<List<String>> memberResourceNames,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace manager group
  final pulumi.Input<String?>? workspaceManagerGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'memberResourceNames': memberResourceNames,
      'resourceGroupName': resourceGroupName,
      'workspaceManagerGroupName': ?workspaceManagerGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      memberResourceNames: pulumi.decodeInput(
        map['memberResourceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceManagerGroupName: pulumi.decodeOptionalInput(
        map['workspaceManagerGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
