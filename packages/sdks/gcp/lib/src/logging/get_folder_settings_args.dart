// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_folder_settings_get_folder_settings_args_doc}
/// Arguments for getFolderSettings.
/// {@endtemplate}
/// {@macro pulumi_logging_get_folder_settings_get_folder_settings_args_doc}
class const GetFolderSettingsArgs({
  /// The ID of the folder for which to retrieve settings.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(folder: pulumi.decodeInput(map['folder'], pulumi.decodeString));
  }
}
