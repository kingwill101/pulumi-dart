// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_versioning_v2_versioning_configuration.dart';

/// {@template pulumi_s3_bucket_versioning_v2_bucket_versioning_v2_args_doc}
/// The set of arguments for BucketVersioningV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_versioning_v2_bucket_versioning_v2_args_doc}
class const BucketVersioningV2Args({
  /// Name of the S3 bucket.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Concatenation of the authentication device's serial number, a space, and the value that is displayed on your authentication device.
  final pulumi.Input<String?>? mfa,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the versioning parameters. See below.
  required final pulumi.Input<BucketVersioningV2VersioningConfiguration>
  versioningConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'mfa': ?mfa,
      'region': ?region,
      'versioningConfiguration':
          pulumi.Input.mapInputValue<
            BucketVersioningV2VersioningConfiguration,
            Map<String, dynamic>
          >(versioningConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      mfa: pulumi.decodeOptionalInput(map['mfa'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      versioningConfiguration: pulumi.decodeObjectInput(
        map['versioningConfiguration'],
        BucketVersioningV2VersioningConfiguration.fromMap,
      ),
    );
  }
}
