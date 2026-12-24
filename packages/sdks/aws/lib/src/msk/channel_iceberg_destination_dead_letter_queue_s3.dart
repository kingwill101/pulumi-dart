// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelIcebergDestinationDeadLetterQueueS3({
  /// ARN of the dead-letter Amazon S3 bucket.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> bucketArn,

  /// Prefix prepended to every dead-letter Amazon S3 object key.
  final pulumi.Input<String?>? errorOutputPrefix,

  /// 12-digit AWS account ID expected to own the dead-letter Amazon S3 bucket.
  final pulumi.Input<String?>? expectedBucketOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'errorOutputPrefix': ?errorOutputPrefix,
      'expectedBucketOwner': ?expectedBucketOwner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      errorOutputPrefix: pulumi.decodeOptionalInput(
        map['errorOutputPrefix'],
        pulumi.decodeString,
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
    );
  }
}
