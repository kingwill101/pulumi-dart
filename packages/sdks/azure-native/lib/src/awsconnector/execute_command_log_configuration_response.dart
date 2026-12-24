// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ExecuteCommandLogConfiguration
class const ExecuteCommandLogConfigurationResponse({
  /// Determines whether to use encryption on the CloudWatch logs. If not specified, encryption will be off.
  final pulumi.Input<bool?>? cloudWatchEncryptionEnabled,

  /// The name of the CloudWatch log group to send logs to.  The CloudWatch log group must already be created.
  final pulumi.Input<String?>? cloudWatchLogGroupName,

  /// The name of the S3 bucket to send logs to.  The S3 bucket must already be created.
  final pulumi.Input<String?>? s3BucketName,

  /// Determines whether to use encryption on the S3 logs. If not specified, encryption is not used.
  final pulumi.Input<bool?>? s3EncryptionEnabled,

  /// An optional folder in the S3 bucket to place logs in.
  final pulumi.Input<String?>? s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchEncryptionEnabled': ?cloudWatchEncryptionEnabled,
      'cloudWatchLogGroupName': ?cloudWatchLogGroupName,
      's3BucketName': ?s3BucketName,
      's3EncryptionEnabled': ?s3EncryptionEnabled,
      's3KeyPrefix': ?s3KeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchEncryptionEnabled: pulumi.decodeOptionalInput(
        map['cloudWatchEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      cloudWatchLogGroupName: pulumi.decodeOptionalInput(
        map['cloudWatchLogGroupName'],
        pulumi.decodeString,
      ),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3EncryptionEnabled: pulumi.decodeOptionalInput(
        map['s3EncryptionEnabled'],
        pulumi.decodeBool,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
