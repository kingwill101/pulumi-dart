// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_easm_label_by_workspace_args_doc}
/// The set of arguments for LabelByWorkspace.
/// {@endtemplate}
/// {@macro pulumi_easm_label_by_workspace_args_doc}
class const LabelByWorkspaceArgs({
  /// Label color.
  final pulumi.Input<String?>? color,

  /// Label display name.
  final pulumi.Input<String?>? displayName,

  /// The name of the Label.
  final pulumi.Input<String?>? labelName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': ?color,
      'displayName': ?displayName,
      'labelName': ?labelName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labelName: pulumi.decodeOptionalInput(
        map['labelName'],
        pulumi.decodeString,
      ),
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
