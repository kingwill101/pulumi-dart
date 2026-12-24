// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterConfigurationExecuteCommandConfigurationLogConfiguration({
  /// Whether to enable encryption on the CloudWatch logs. If not specified, encryption will be disabled.
  final pulumi.Input<bool?>? cloudWatchEncryptionEnabled,

  /// Name of the CloudWatch log group to send logs to.
  final pulumi.Input<String?>? cloudWatchLogGroupName,

  /// Whether to enable encryption on the logs sent to S3. If not specified, encryption will be disabled.
  final pulumi.Input<bool?>? s3BucketEncryptionEnabled,

  /// Name of the S3 bucket to send logs to.
  final pulumi.Input<String?>? s3BucketName,

  /// Optional folder in the S3 bucket to place logs in.
  final pulumi.Input<String?>? s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchEncryptionEnabled': ?cloudWatchEncryptionEnabled,
      'cloudWatchLogGroupName': ?cloudWatchLogGroupName,
      's3BucketEncryptionEnabled': ?s3BucketEncryptionEnabled,
      's3BucketName': ?s3BucketName,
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
      s3BucketEncryptionEnabled: pulumi.decodeOptionalInput(
        map['s3BucketEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
