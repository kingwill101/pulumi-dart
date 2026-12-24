// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InvocationJobOutputDataConfigS3OutputDataConfig({
  /// ID of the AWS account that owns the S3 bucket containing the output data.
  final pulumi.Input<String?>? s3BucketOwner,

  /// ARN of the KMS key that encrypts the S3 location of the output data.
  final pulumi.Input<String?>? s3EncryptionKeyId,

  /// S3 location where the results of the batch inference job are stored.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketOwner': ?s3BucketOwner,
      's3EncryptionKeyId': ?s3EncryptionKeyId,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketOwner: pulumi.decodeOptionalInput(
        map['s3BucketOwner'],
        pulumi.decodeString,
      ),
      s3EncryptionKeyId: pulumi.decodeOptionalInput(
        map['s3EncryptionKeyId'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
