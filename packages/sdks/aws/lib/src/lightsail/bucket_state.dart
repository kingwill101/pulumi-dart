// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Bucket resources.
class const BucketState({
  /// ARN of the Lightsail bucket.
  final pulumi.Input<String?>? arn,

  /// Availability Zone. Follows the format us-east-2a (case-sensitive).
  final pulumi.Input<String?>? availabilityZone,

  /// Bundle ID to use for the bucket. A bucket bundle specifies the monthly cost, storage space, and data transfer quota for a bucket. Use the [get-bucket-bundles](https://docs.aws.amazon.com/cli/latest/reference/lightsail/get-bucket-bundles.html) CLI command to get a list of bundle IDs that you can specify.
  final pulumi.Input<String?>? bundleId,

  /// Date and time when the bucket was created.
  final pulumi.Input<String?>? createdAt,

  /// Whether to force delete non-empty buckets using `pulumi destroy`. AWS by default will not delete a bucket which is not empty, to prevent losing bucket data and affecting other resources in Lightsail. If `forceDelete` is set to `true` the bucket will be deleted even when not empty.
  final pulumi.Input<bool?>? forceDelete,

  /// Name for the bucket.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Support code for the resource. Include this code in your email to support when you have questions about a resource in Lightsail. This code enables our support team to look up your Lightsail information more easily.
  final pulumi.Input<String?>? supportCode,

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// URL of the bucket.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'bundleId': ?bundleId,
      'createdAt': ?createdAt,
      'forceDelete': ?forceDelete,
      'name': ?name,
      'region': ?region,
      'supportCode': ?supportCode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
