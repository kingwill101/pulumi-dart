// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SinkPolicy resources.
class const SinkPolicyState({
  /// ARN of the Sink.
  final pulumi.Input<String?>? arn,

  /// JSON policy to use. If you are updating an existing policy, the entire existing policy is replaced by what you specify here.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID string that AWS generated as part of the sink ARN.
  final pulumi.Input<String?>? sinkId,

  /// ARN of the sink to attach this policy to.
  final pulumi.Input<String?>? sinkIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'policy': ?policy,
      'region': ?region,
      'sinkId': ?sinkId,
      'sinkIdentifier': ?sinkIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sinkId: pulumi.decodeOptionalInput(map['sinkId'], pulumi.decodeString),
      sinkIdentifier: pulumi.decodeOptionalInput(
        map['sinkIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
