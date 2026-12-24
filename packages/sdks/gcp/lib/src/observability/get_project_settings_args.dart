// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_get_project_settings_get_project_settings_args_doc}
/// Arguments for getProjectSettings.
/// {@endtemplate}
/// {@macro pulumi_observability_get_project_settings_get_project_settings_args_doc}
class const GetProjectSettingsArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
