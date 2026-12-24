// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_versioning_v2_versioning_configuration.dart';

/// Input properties used for looking up and filtering BucketVersioningV2 resources.
class const BucketVersioningV2State({
  /// Name of the S3 bucket.
  final pulumi.Input<String?>? bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Concatenation of the authentication device's serial number, a space, and the value that is displayed on your authentication device.
  final pulumi.Input<String?>? mfa,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the versioning parameters. See below.
  final pulumi.Input<BucketVersioningV2VersioningConfiguration?>?
  versioningConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'mfa': ?mfa,
      'region': ?region,
      'versioningConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketVersioningV2VersioningConfiguration,
            Map<String, dynamic>
          >(versioningConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      mfa: pulumi.decodeOptionalInput(map['mfa'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      versioningConfiguration: pulumi.decodeOptionalObjectInput(
        map['versioningConfiguration'],
        BucketVersioningV2VersioningConfiguration.fromMap,
      ),
    );
  }
}
