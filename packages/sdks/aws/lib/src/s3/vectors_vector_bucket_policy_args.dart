// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_vectors_vector_bucket_policy_vectors_vector_bucket_policy_args_doc}
/// The set of arguments for VectorsVectorBucketPolicy.
/// {@endtemplate}
/// {@macro pulumi_s3_vectors_vector_bucket_policy_vectors_vector_bucket_policy_args_doc}
class const VectorsVectorBucketPolicyArgs({
  /// Policy document.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the vector bucket.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vectorBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'vectorBucketArn': vectorBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vectorBucketArn: pulumi.decodeInput(
        map['vectorBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
