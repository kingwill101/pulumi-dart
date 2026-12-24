// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VectorsVectorBucketPolicy resources.
class const VectorsVectorBucketPolicyState({
  /// Policy document.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the vector bucket.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vectorBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'region': ?region,
      'vectorBucketArn': ?vectorBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vectorBucketArn: pulumi.decodeOptionalInput(
        map['vectorBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
