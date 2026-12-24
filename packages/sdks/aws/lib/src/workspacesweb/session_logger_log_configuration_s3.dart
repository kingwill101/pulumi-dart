// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionLoggerLogConfigurationS3({
  /// S3 bucket name where logs are delivered.
  required final pulumi.Input<String> bucket,

  /// Expected bucket owner of the target S3 bucket.
  final pulumi.Input<String?>? bucketOwner,

  /// Folder structure that defines the organizational structure for log files in S3. Valid values: `FlatStructure`, `DateBasedStructure`.
  required final pulumi.Input<String> folderStructure,

  /// S3 path prefix that determines where log files are stored.
  final pulumi.Input<String?>? keyPrefix,

  /// Format of the log file written to S3. Valid values: `Json`, `Parquet`.
  required final pulumi.Input<String> logFileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketOwner': ?bucketOwner,
      'folderStructure': folderStructure,
      'keyPrefix': ?keyPrefix,
      'logFileFormat': logFileFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketOwner: pulumi.decodeOptionalInput(
        map['bucketOwner'],
        pulumi.decodeString,
      ),
      folderStructure: pulumi.decodeInput(
        map['folderStructure'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
      logFileFormat: pulumi.decodeInput(
        map['logFileFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
