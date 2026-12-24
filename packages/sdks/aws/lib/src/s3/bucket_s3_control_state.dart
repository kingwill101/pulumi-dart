// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Bucket resources.
class const BucketS3ControlState({
  /// ARN of the bucket.
  final pulumi.Input<String?>? arn,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucket,

  /// UTC creation date in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? creationDate,

  /// Identifier of the Outpost to contain this bucket.
  final pulumi.Input<String?>? outpostId,

  /// Boolean whether Public Access Block is enabled.
  final pulumi.Input<bool?>? publicAccessBlockEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bucket': ?bucket,
      'creationDate': ?creationDate,
      'outpostId': ?outpostId,
      'publicAccessBlockEnabled': ?publicAccessBlockEnabled,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      outpostId: pulumi.decodeOptionalInput(
        map['outpostId'],
        pulumi.decodeString,
      ),
      publicAccessBlockEnabled: pulumi.decodeOptionalInput(
        map['publicAccessBlockEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
