// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oam_sink_policy_sink_policy_args_doc}
/// The set of arguments for SinkPolicy.
/// {@endtemplate}
/// {@macro pulumi_oam_sink_policy_sink_policy_args_doc}
class const SinkPolicyArgs({
  /// JSON policy to use. If you are updating an existing policy, the entire existing policy is replaced by what you specify here.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the sink to attach this policy to.
  required final pulumi.Input<String> sinkIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'sinkIdentifier': sinkIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sinkIdentifier: pulumi.decodeInput(
        map['sinkIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
