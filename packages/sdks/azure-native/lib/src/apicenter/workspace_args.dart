// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apicenter_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_apicenter_workspace_args_doc}
class const WorkspaceArgs({
  /// Workspace description.
  final pulumi.Input<String?>? description,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// Workspace title.
  required final pulumi.Input<String> title,

  /// The name of the workspace.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'title': title,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
