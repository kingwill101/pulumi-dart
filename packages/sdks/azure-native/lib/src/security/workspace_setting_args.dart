// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_workspace_setting_args_doc}
/// The set of arguments for WorkspaceSetting.
/// {@endtemplate}
/// {@macro pulumi_security_workspace_setting_args_doc}
class const WorkspaceSettingArgs({
  /// All the VMs in this scope will send their security data to the mentioned workspace unless overridden by a setting with more specific scope
  required final pulumi.Input<String> scope,

  /// The full Azure ID of the workspace to save the data in
  required final pulumi.Input<String> workspaceId,

  /// Name of the security setting
  final pulumi.Input<String?>? workspaceSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope': scope,
      'workspaceId': workspaceId,
      'workspaceSettingName': ?workspaceSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceSettingName: pulumi.decodeOptionalInput(
        map['workspaceSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
