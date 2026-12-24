// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultiRegionAccessPointDetailsPublicAccessBlock({
  /// Whether Amazon S3 should block public ACLs for buckets in this account. Defaults to `true`. Enabling this setting does not affect existing policies or ACLs. When set to `true`, PUT Bucket ACL and PUT Object ACL calls fail if the specified ACL is public, PUT Object calls fail if the request includes a public ACL, and PUT Bucket calls fail if the request includes a public ACL.
  final pulumi.Input<bool?>? blockPublicAcls,

  /// Whether Amazon S3 should block public bucket policies for buckets in this account. Defaults to `true`. Enabling this setting does not affect existing bucket policies. When set to `true`, Amazon S3 rejects calls to PUT Bucket policy if the specified bucket policy allows public access.
  final pulumi.Input<bool?>? blockPublicPolicy,

  /// Whether Amazon S3 should ignore public ACLs for buckets in this account. Defaults to `true`. Enabling this setting does not affect the persistence of any existing ACLs and doesn't prevent new public ACLs from being set. When set to `true`, Amazon S3 ignores all public ACLs on buckets in this account and any objects that they contain.
  final pulumi.Input<bool?>? ignorePublicAcls,

  /// Whether Amazon S3 should restrict public bucket policies for buckets in this account. Defaults to `true`. Enabling this setting does not affect previously stored bucket policies, except that public and cross-account access within any public bucket policy, including non-public delegation to specific accounts, is blocked. When set to `true`, only the bucket owner and AWS Services can access buckets with public policies.
  final pulumi.Input<bool?>? restrictPublicBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicAcls': ?blockPublicAcls,
      'blockPublicPolicy': ?blockPublicPolicy,
      'ignorePublicAcls': ?ignorePublicAcls,
      'restrictPublicBuckets': ?restrictPublicBuckets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
