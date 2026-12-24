// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrustStore resources.
class const TrustStoreState({
  /// ARN of the Trust Store (matches `id`).
  final pulumi.Input<String?>? arn,

  /// ARN suffix for use with CloudWatch Metrics.
  final pulumi.Input<String?>? arnSuffix,

  /// S3 Bucket name holding the client certificate CA bundle.
  final pulumi.Input<String?>? caCertificatesBundleS3Bucket,

  /// S3 object key holding the client certificate CA bundle.
  final pulumi.Input<String?>? caCertificatesBundleS3Key,

  /// Version ID of CA bundle S3 bucket object, if versioned, defaults to latest if omitted.
  final pulumi.Input<String?>? caCertificatesBundleS3ObjectVersion,

  /// Name of the Trust Store. If omitted, the provider will assign a random, unique name. This name must be unique per region per account, can have a maximum of 32 characters, must contain only alphanumeric characters or hyphens, and must not begin or end with a hyphen.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`. Cannot be longer than 6 characters.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnSuffix': ?arnSuffix,
      'caCertificatesBundleS3Bucket': ?caCertificatesBundleS3Bucket,
      'caCertificatesBundleS3Key': ?caCertificatesBundleS3Key,
      'caCertificatesBundleS3ObjectVersion':
          ?caCertificatesBundleS3ObjectVersion,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      arnSuffix: pulumi.decodeOptionalInput(
        map['arnSuffix'],
        pulumi.decodeString,
      ),
      caCertificatesBundleS3Bucket: pulumi.decodeOptionalInput(
        map['caCertificatesBundleS3Bucket'],
        pulumi.decodeString,
      ),
      caCertificatesBundleS3Key: pulumi.decodeOptionalInput(
        map['caCertificatesBundleS3Key'],
        pulumi.decodeString,
      ),
      caCertificatesBundleS3ObjectVersion: pulumi.decodeOptionalInput(
        map['caCertificatesBundleS3ObjectVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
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
