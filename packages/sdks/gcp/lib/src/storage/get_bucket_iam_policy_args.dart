// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_bucket_iam_policy_get_bucket_iam_policy_args_doc}
/// Arguments for getBucketIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_get_bucket_iam_policy_get_bucket_iam_policy_args_doc}
class const GetBucketIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString));
  }
}
