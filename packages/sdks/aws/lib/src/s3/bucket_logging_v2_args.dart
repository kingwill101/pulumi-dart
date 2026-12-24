// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_logging_v2_target_grant.dart';
import 'bucket_logging_v2_target_object_key_format.dart';

/// {@template pulumi_s3_bucket_logging_v2_bucket_logging_v2_args_doc}
/// The set of arguments for BucketLoggingV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_logging_v2_bucket_logging_v2_args_doc}
class const BucketLoggingV2Args({
  /// Name of the bucket.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the bucket where you want Amazon S3 to store server access logs.
  required final pulumi.Input<String> targetBucket,

  /// Set of configuration blocks with information for granting permissions. See below.
  final pulumi.Input<List<BucketLoggingV2TargetGrant>?>? targetGrants,

  /// Amazon S3 key format for log objects. See below.
  final pulumi.Input<BucketLoggingV2TargetObjectKeyFormat?>?
  targetObjectKeyFormat,

  /// Prefix for all log object keys.
  required final pulumi.Input<String> targetPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
      'targetBucket': targetBucket,
      'targetGrants':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLoggingV2TargetGrant>,
            List<Map<String, dynamic>>
          >(
            targetGrants,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLoggingV2TargetGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetObjectKeyFormat':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLoggingV2TargetObjectKeyFormat,
            Map<String, dynamic>
          >(targetObjectKeyFormat, (value) => value.toMap()),
      'targetPrefix': targetPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetBucket: pulumi.decodeInput(
        map['targetBucket'],
        pulumi.decodeString,
      ),
      targetGrants: pulumi.decodeOptionalInput(
        map['targetGrants'],
        (value) =>
            pulumi.decodeObjectList(value, BucketLoggingV2TargetGrant.fromMap),
      ),
      targetObjectKeyFormat: pulumi.decodeOptionalObjectInput(
        map['targetObjectKeyFormat'],
        BucketLoggingV2TargetObjectKeyFormat.fromMap,
      ),
      targetPrefix: pulumi.decodeInput(
        map['targetPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
