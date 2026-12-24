// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_workspace_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_workspace_workspace_args_doc}
class const WorkspaceArgs({
  /// The scope of VMs to send their security data to the desired workspace, unless overridden by a setting with more specific scope.
  required final pulumi.Input<String> scope,

  /// The ID of the Log Analytics Workspace to save the data in.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope, 'workspaceId': workspaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
