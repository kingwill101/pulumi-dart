// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FtpUserStorageDirectoryMapping({
  /// The Cloud Storage bucket name. Omit the gs://.
  final pulumi.Input<String?>? bucket,

  /// The path of a folder within the bucket to set as the root directory for this directory mapping.
  final pulumi.Input<String?>? bucketPrefix,

  /// The directory path in the virtual file system.
  final pulumi.Input<String?>? directory,

  /// The access level for the directory. For read-only access, set this value to READ_ONLY. For read and write access, set this value to READ_WRITE.
  /// Possible values are: `READ_ONLY`, `READ_WRITE`.
  final pulumi.Input<String?>? permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'bucketPrefix': ?bucketPrefix,
      'directory': ?directory,
      'permission': ?permission,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      directory: pulumi.decodeOptionalInput(
        map['directory'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        pulumi.decodeString,
      ),
    );
  }
}
