// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_folder_intelligence_config_get_control_folder_intelligence_config_args_doc}
/// Arguments for getControlFolderIntelligenceConfig.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_folder_intelligence_config_get_control_folder_intelligence_config_args_doc}
class const GetControlFolderIntelligenceConfigArgs({
  /// Identifier of the GCP Folder. For GCP Folder, this field can be folder number.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
