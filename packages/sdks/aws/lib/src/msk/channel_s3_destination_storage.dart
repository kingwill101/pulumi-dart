// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelS3DestinationStorage({
  /// ARN of the destination Amazon S3 bucket.
  required final pulumi.Input<String> bucketArn,

  /// Compression codec applied to delivered Amazon S3 objects.
  required final pulumi.Input<String> compressionType,

  /// 12-digit AWS account ID expected to own the Amazon S3 bucket.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Template that controls the Amazon S3 object key for each delivered record.
  final pulumi.Input<String?>? outputKeyTemplate,

  /// Prefix prepended to every Amazon S3 object key written by the channel.
  final pulumi.Input<String?>? outputPrefix,

  /// Amazon S3 storage class for delivered objects.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'compressionType': compressionType,
      'expectedBucketOwner': ?expectedBucketOwner,
      'outputKeyTemplate': ?outputKeyTemplate,
      'outputPrefix': ?outputPrefix,
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      compressionType: pulumi.decodeInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      outputKeyTemplate: pulumi.decodeOptionalInput(
        map['outputKeyTemplate'],
        pulumi.decodeString,
      ),
      outputPrefix: pulumi.decodeOptionalInput(
        map['outputPrefix'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
