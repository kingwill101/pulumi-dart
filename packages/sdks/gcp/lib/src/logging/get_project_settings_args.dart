// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_project_settings_get_project_settings_args_doc}
/// Arguments for getProjectSettings.
/// {@endtemplate}
/// {@macro pulumi_logging_get_project_settings_get_project_settings_args_doc}
class const GetProjectSettingsArgs({
  /// The ID of the project for which to retrieve settings.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
