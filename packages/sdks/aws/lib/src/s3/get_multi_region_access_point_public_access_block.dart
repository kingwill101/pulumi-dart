// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMultiRegionAccessPointPublicAccessBlock({
  /// Whether Amazon S3 should block public access control lists (ACLs). When set to `true`, PUT Bucket ACL and PUT Object ACL calls fail if the specified ACL is public, PUT Object calls fail if the request includes a public ACL, and PUT Bucket calls fail if the request includes a public ACL.
  required final pulumi.Input<bool> blockPublicAcls,

  /// Whether Amazon S3 should block public bucket policies for buckets in this account. When set to `true`, Amazon S3 rejects calls to PUT Bucket policy if the specified bucket policy allows public access.
  required final pulumi.Input<bool> blockPublicPolicy,

  /// Whether Amazon S3 should ignore public ACLs for buckets in this account. When set to `true`, Amazon S3 ignores all public ACLs on buckets in this account and any objects that they contain.
  required final pulumi.Input<bool> ignorePublicAcls,

  /// Whether Amazon S3 should restrict public bucket policies for buckets in this account. When set to `true`, only the bucket owner and AWS Services can access buckets with public policies.
  required final pulumi.Input<bool> restrictPublicBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicAcls': blockPublicAcls,
      'blockPublicPolicy': blockPublicPolicy,
      'ignorePublicAcls': ignorePublicAcls,
      'restrictPublicBuckets': restrictPublicBuckets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockPublicAcls: pulumi.decodeInput(
        map['blockPublicAcls'],
        pulumi.decodeBool,
      ),
      blockPublicPolicy: pulumi.decodeInput(
        map['blockPublicPolicy'],
        pulumi.decodeBool,
      ),
      ignorePublicAcls: pulumi.decodeInput(
        map['ignorePublicAcls'],
        pulumi.decodeBool,
      ),
      restrictPublicBuckets: pulumi.decodeInput(
        map['restrictPublicBuckets'],
        pulumi.decodeBool,
      ),
    );
  }
}
