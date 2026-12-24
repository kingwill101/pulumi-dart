// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_folder_settings_folder_settings_args_doc}
/// The set of arguments for FolderSettings.
/// {@endtemplate}
/// {@macro pulumi_observability_folder_settings_folder_settings_args_doc}
class const FolderSettingsArgs({
  /// The default storage location for new resources, e.g. buckets. Only valid for global location.
  final pulumi.Input<String?>? defaultStorageLocation,

  /// The folder ID.
  required final pulumi.Input<String> folder,

  /// The default Cloud KMS key to use for new resources. Only valid for regional locations.
  final pulumi.Input<String?>? kmsKeyName,

  /// The location of the settings.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocation': ?defaultStorageLocation,
      'folder': folder,
      'kmsKeyName': ?kmsKeyName,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocation: pulumi.decodeOptionalInput(
        map['defaultStorageLocation'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
