// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TopicPolicy resources.
class const TopicPolicyState({
  /// The ARN of the SNS topic
  final pulumi.Input<String?>? arn,

  /// The AWS Account ID of the SNS topic owner
  final pulumi.Input<String?>? owner,

  /// The fully-formed AWS policy as JSON.
  final pulumi.Input<dynamic>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'owner': ?owner,
      'policy': ?policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
