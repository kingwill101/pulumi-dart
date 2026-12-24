// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeLogConfigurationS3LogDestination({
  /// Name of the Amazon S3 bucket to which EventBridge delivers the log records for the pipe.
  required final pulumi.Input<String> bucketName,

  /// Amazon Web Services account that owns the Amazon S3 bucket to which EventBridge delivers the log records for the pipe.
  required final pulumi.Input<String> bucketOwner,

  /// EventBridge format for the log records. Valid values `json`, `plain` and `w3c`.
  final pulumi.Input<String?>? outputFormat,

  /// Prefix text with which to begin Amazon S3 log object names.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketOwner': bucketOwner,
      'outputFormat': ?outputFormat,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketOwner: pulumi.decodeInput(map['bucketOwner'], pulumi.decodeString),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
