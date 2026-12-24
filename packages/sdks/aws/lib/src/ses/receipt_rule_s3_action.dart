// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleS3Action({
  /// Name of the S3 bucket.
  required final pulumi.Input<String> bucketName,

  /// ARN of the IAM role to be used by Amazon Simple Email Service while writing to the Amazon S3 bucket, optionally encrypting your mail via the provided customer managed key, and publishing to the Amazon SNS topic.
  final pulumi.Input<String?>? iamRoleArn,

  /// ARN of the KMS key.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Key prefix of the S3 bucket.
  final pulumi.Input<String?>? objectKeyPrefix,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// ARN of an SNS topic to notify.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'iamRoleArn': ?iamRoleArn,
      'kmsKeyArn': ?kmsKeyArn,
      'objectKeyPrefix': ?objectKeyPrefix,
      'position': position,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      objectKeyPrefix: pulumi.decodeOptionalInput(
        map['objectKeyPrefix'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
