// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_folder_settings_folder_settings_args_doc}
/// The set of arguments for FolderSettings.
/// {@endtemplate}
/// {@macro pulumi_logging_folder_settings_folder_settings_args_doc}
class const FolderSettingsArgs({
  /// If set to true, the _Default sink in newly created projects and folders will created in a disabled state. This can be used to automatically disable log storage if there is already an aggregated sink configured in the hierarchy. The _Default sink can be re-enabled manually if needed.
  final pulumi.Input<bool?>? disableDefaultSink,

  /// The folder for which to retrieve settings.
  required final pulumi.Input<String> folder,

  /// The resource name for the configured Cloud KMS key.
  final pulumi.Input<String?>? kmsKeyName,

  /// The storage location that Cloud Logging will use to create new resources when a location is needed but not explicitly provided.
  final pulumi.Input<String?>? storageLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableDefaultSink': ?disableDefaultSink,
      'folder': folder,
      'kmsKeyName': ?kmsKeyName,
      'storageLocation': ?storageLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableDefaultSink: pulumi.decodeOptionalInput(
        map['disableDefaultSink'],
        pulumi.decodeBool,
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      storageLocation: pulumi.decodeOptionalInput(
        map['storageLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
