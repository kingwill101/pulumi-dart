// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_linked_workspace_args_doc}
/// Arguments for getLinkedWorkspace.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_linked_workspace_args_doc}
class const GetLinkedWorkspaceArgs({
  /// Friendly name of the linked workspace
  required final pulumi.Input<String> linkName,

  /// Name of the resource group in which workspace is located.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkName': linkName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkName: pulumi.decodeInput(map['linkName'], pulumi.decodeString),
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
