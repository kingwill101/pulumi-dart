import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// {@template pulumi_sns_topic_policy_topic_policy_args_doc}
/// The set of arguments for TopicPolicy.
/// {@endtemplate}
/// {@macro pulumi_sns_topic_policy_topic_policy_args_doc}
class const TopicPolicyArgs({
  /// The ARN of the SNS topic
  required final pulumi.Input<String> arn,

  /// The fully-formed AWS policy as JSON.
  required final pulumi.Input<dynamic> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  /// Typed view of [policy].
  pulumi.Output<pulumi.Union<String, PolicyDocument>> get policyValue =>
      policy.toOutput().apply<pulumi.Union<String, PolicyDocument>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for policy'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'policy': policy, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
