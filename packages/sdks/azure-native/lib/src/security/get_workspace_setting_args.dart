// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_workspace_setting_args_doc}
/// Arguments for getWorkspaceSetting.
/// {@endtemplate}
/// {@macro pulumi_security_get_workspace_setting_args_doc}
class const GetWorkspaceSettingArgs({
  /// Name of the security setting
  required final pulumi.Input<String> workspaceSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workspaceSettingName': workspaceSettingName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workspaceSettingName: pulumi.decodeInput(
        map['workspaceSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
