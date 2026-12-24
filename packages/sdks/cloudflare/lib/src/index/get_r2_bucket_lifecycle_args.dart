// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_r2_bucket_lifecycle_get_r2_bucket_lifecycle_args_doc}
/// Arguments for getR2BucketLifecycle.
/// {@endtemplate}
/// {@macro pulumi_index_get_r2_bucket_lifecycle_get_r2_bucket_lifecycle_args_doc}
class const GetR2BucketLifecycleArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'bucketName': bucketName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
    );
  }
}
