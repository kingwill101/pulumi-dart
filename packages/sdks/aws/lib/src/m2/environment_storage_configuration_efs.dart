// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentStorageConfigurationEfs({
  /// ID of the EFS filesystem to mount.
  required final pulumi.Input<String> fileSystemId,

  /// Path to mount the filesystem on, must start with `/m2/mount/`.
  required final pulumi.Input<String> mountPoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'mountPoint': mountPoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
    );
  }
}
