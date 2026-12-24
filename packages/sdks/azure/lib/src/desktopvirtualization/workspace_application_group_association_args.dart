// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_workspace_application_group_association_workspace_application_group_association_args_doc}
/// The set of arguments for WorkspaceApplicationGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_workspace_application_group_association_workspace_application_group_association_args_doc}
class const WorkspaceApplicationGroupAssociationArgs({
  /// The resource ID for the Virtual Desktop Application Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationGroupId,

  /// The resource ID for the Virtual Desktop Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupId': applicationGroupId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupId: pulumi.decodeInput(
        map['applicationGroupId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
