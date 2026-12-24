// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Export disk details
class const ExportDiskDetailsResponse({
  /// Path to backed up manifest, only returned if enableManifestBackup is true.
  required final pulumi.Input<String> backupManifestCloudPath,

  /// The relative path of the manifest file on the disk.
  required final pulumi.Input<String> manifestFile,

  /// The Base16-encoded MD5 hash of the manifest file on the disk.
  required final pulumi.Input<String> manifestHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManifestCloudPath': backupManifestCloudPath,
      'manifestFile': manifestFile,
      'manifestHash': manifestHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManifestCloudPath: pulumi.decodeInput(
        map['backupManifestCloudPath'],
        pulumi.decodeString,
      ),
      manifestFile: pulumi.decodeInput(
        map['manifestFile'],
        pulumi.decodeString,
      ),
      manifestHash: pulumi.decodeInput(
        map['manifestHash'],
        pulumi.decodeString,
      ),
    );
  }
}
