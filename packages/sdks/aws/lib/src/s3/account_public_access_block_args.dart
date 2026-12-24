// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_account_public_access_block_account_public_access_block_args_doc}
/// The set of arguments for AccountPublicAccessBlock.
/// {@endtemplate}
/// {@macro pulumi_s3_account_public_access_block_account_public_access_block_args_doc}
class const AccountPublicAccessBlockArgs({
  /// AWS account ID to configure. Defaults to automatically determined account ID of the this provider AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Whether Amazon S3 should block public ACLs for buckets in this account. Defaults to `false`. Enabling this setting does not affect existing policies or ACLs. When set to `true`, PUT Bucket ACL and PUT Object ACL calls fail if the specified ACL allows public access, and PUT Object calls fail if the request includes a public ACL.
  final pulumi.Input<bool?>? blockPublicAcls,

  /// Whether Amazon S3 should block public bucket policies for buckets in this account. Defaults to `false`. Enabling this setting does not affect existing bucket policies. When set to `true`, Amazon S3 rejects calls to PUT Bucket policy if the specified bucket policy allows public access.
  final pulumi.Input<bool?>? blockPublicPolicy,

  /// Whether Amazon S3 should ignore public ACLs for buckets in this account. Defaults to `false`. Enabling this setting does not affect the persistence of any existing ACLs and doesn't prevent new public ACLs from being set. When set to `true`, Amazon S3 ignores all public ACLs on buckets in this account and any objects that they contain.
  final pulumi.Input<bool?>? ignorePublicAcls,

  /// Whether Amazon S3 should restrict public bucket policies for buckets in this account. Defaults to `false`. Enabling this setting does not affect previously stored bucket policies, except that public and cross-account access within any public bucket policy, including non-public delegation to specific accounts, is blocked. When set to `true`, only the bucket owner and AWS Services can access buckets with public policies.
  final pulumi.Input<bool?>? restrictPublicBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'blockPublicAcls': ?blockPublicAcls,
      'blockPublicPolicy': ?blockPublicPolicy,
      'ignorePublicAcls': ?ignorePublicAcls,
      'restrictPublicBuckets': ?restrictPublicBuckets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      blockPublicAcls: pulumi.decodeOptionalInput(
        map['blockPublicAcls'],
        pulumi.decodeBool,
      ),
      blockPublicPolicy: pulumi.decodeOptionalInput(
        map['blockPublicPolicy'],
        pulumi.decodeBool,
      ),
      ignorePublicAcls: pulumi.decodeOptionalInput(
        map['ignorePublicAcls'],
        pulumi.decodeBool,
      ),
      restrictPublicBuckets: pulumi.decodeOptionalInput(
        map['restrictPublicBuckets'],
        pulumi.decodeBool,
      ),
    );
  }
}
