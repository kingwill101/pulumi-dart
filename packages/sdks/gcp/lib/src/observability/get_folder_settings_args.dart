// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_get_folder_settings_get_folder_settings_args_doc}
/// Arguments for getFolderSettings.
/// {@endtemplate}
/// {@macro pulumi_observability_get_folder_settings_get_folder_settings_args_doc}
class const GetFolderSettingsArgs({
  /// The folder for which to retrieve settings.
  required final pulumi.Input<String> folder,

  /// The location of the settings.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder, 'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
