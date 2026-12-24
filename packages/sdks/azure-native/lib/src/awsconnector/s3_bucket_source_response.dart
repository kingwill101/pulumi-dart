// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of S3BucketSource
class const S3BucketSourceResponse({
  /// The S3 bucket that is being imported from.
  final pulumi.Input<String?>? s3Bucket,

  /// The account number of the S3 bucket that is being imported from. If the bucket is owned by the requester this is optional.
  final pulumi.Input<String?>? s3BucketOwner,

  /// The key prefix shared by all S3 Objects that are being imported.
  final pulumi.Input<String?>? s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Bucket': ?s3Bucket,
      's3BucketOwner': ?s3BucketOwner,
      's3KeyPrefix': ?s3KeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3BucketOwner: pulumi.decodeOptionalInput(
        map['s3BucketOwner'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
