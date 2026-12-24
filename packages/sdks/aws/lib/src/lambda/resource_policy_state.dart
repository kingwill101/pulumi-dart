// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourcePolicy resources.
class const ResourcePolicyState({
  /// JSON-formatted resource-based policy document to attach to the Lambda resource. This replaces the entire policy on the resource. Maximum 20,480 characters.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Lambda function, function version, or function alias to attach the policy to. Can be a qualified or unqualified ARN.
  final pulumi.Input<String?>? resourceArn,

  /// Unique identifier for the current revision of the policy.
  final pulumi.Input<String?>? revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'revisionId': ?revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
