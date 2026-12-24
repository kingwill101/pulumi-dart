// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_spaces_bucket_policy_spaces_bucket_policy_args_doc}
/// The set of arguments for SpacesBucketPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_spaces_bucket_policy_spaces_bucket_policy_args_doc}
class const SpacesBucketPolicyArgs({
  /// The name of the bucket to which to apply the policy.
  required final pulumi.Input<String> bucket,

  /// The text of the policy.
  required final pulumi.Input<String> policy,

  /// The region where the bucket resides.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'policy': policy,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
