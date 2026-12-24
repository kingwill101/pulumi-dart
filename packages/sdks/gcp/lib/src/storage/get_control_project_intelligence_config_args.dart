// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_project_intelligence_config_get_control_project_intelligence_config_args_doc}
/// Arguments for getControlProjectIntelligenceConfig.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_project_intelligence_config_get_control_project_intelligence_config_args_doc}
class const GetControlProjectIntelligenceConfigArgs({
  /// Identifier of the GCP project. For GCP project, this field can be project name or project number.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
