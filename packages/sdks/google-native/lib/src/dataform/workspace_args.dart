// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataform_v1beta1_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_workspace_args_doc}
class const WorkspaceArgs({
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,

  /// Required. The ID to use for the workspace, which will become the final component of the workspace's resource name.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'project': ?project,
      'repositoryId': repositoryId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
