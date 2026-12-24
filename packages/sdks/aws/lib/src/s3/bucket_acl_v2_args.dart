// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_acl_v2_access_control_policy.dart';

/// {@template pulumi_s3_bucket_acl_v2_bucket_acl_v2_args_doc}
/// The set of arguments for BucketAclV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_acl_v2_bucket_acl_v2_args_doc}
class const BucketAclV2Args({
  /// Configuration block that sets the ACL permissions for an object per grantee. See below.
  final pulumi.Input<BucketAclV2AccessControlPolicy?>? accessControlPolicy,

  /// Canned ACL to apply to the bucket. Valid values: `private`, `public-read`, `public-read-write`, `aws-exec-read`, `authenticated-read`, `bucket-owner-read`, `bucket-owner-full-control`, `log-delivery-write`. Full details are available on the [AWS documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/acl-overview.html#canned-acl).
  final pulumi.Input<String?>? acl,

  /// Bucket to which to apply the ACL.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BucketAclV2AccessControlPolicy,
            Map<String, dynamic>
          >(accessControlPolicy, (value) => value.toMap()),
      'acl': ?acl,
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlPolicy: pulumi.decodeOptionalObjectInput(
        map['accessControlPolicy'],
        BucketAclV2AccessControlPolicy.fromMap,
      ),
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
