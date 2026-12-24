// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionWriteToS3({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// ARN of the IAM role used to write to S3.
  required final pulumi.Input<String> roleArn,

  /// Name of the S3 bucket.
  required final pulumi.Input<String> s3Bucket,

  /// S3 object key prefix.
  final pulumi.Input<String?>? s3Prefix,

  /// KMS key identifier used to encrypt the email.
  final pulumi.Input<String?>? s3SseKmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'roleArn': roleArn,
      's3Bucket': s3Bucket,
      's3Prefix': ?s3Prefix,
      's3SseKmsKeyId': ?s3SseKmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
      s3SseKmsKeyId: pulumi.decodeOptionalInput(
        map['s3SseKmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
