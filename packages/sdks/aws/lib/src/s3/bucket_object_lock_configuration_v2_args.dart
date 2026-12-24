// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_lock_configuration_v2_rule.dart';

/// {@template pulumi_s3_bucket_object_lock_configuration_v2_bucket_object_lock_configuration_v2_args_doc}
/// The set of arguments for BucketObjectLockConfigurationV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_object_lock_configuration_v2_bucket_object_lock_configuration_v2_args_doc}
class const BucketObjectLockConfigurationV2Args({
  /// Name of the bucket.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Whether this bucket has an Object Lock configuration enabled. Defaults to `Enabled`. Valid values: `Enabled`.
  final pulumi.Input<String?>? objectLockEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for specifying the Object Lock rule for the specified object. See below.
  final pulumi.Input<BucketObjectLockConfigurationV2Rule?>? rule,

  /// Token to allow Object Lock to be enabled for an existing bucket. To enable Object Lock for an existing bucket, you must first enable versioning on the bucket and then enable Object Lock. For more details on versioning, see the `aws.s3.BucketVersioning` resource.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'objectLockEnabled': ?objectLockEnabled,
      'region': ?region,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectLockConfigurationV2Rule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      objectLockEnabled: pulumi.decodeOptionalInput(
        map['objectLockEnabled'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        BucketObjectLockConfigurationV2Rule.fromMap,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
