import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// {@template pulumi_iam_group_policy_group_policy_args_doc}
/// The set of arguments for GroupPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_group_policy_group_policy_args_doc}
class const GroupPolicyArgs({
  /// The IAM group to attach to the policy.
  required final pulumi.Input<String> group,

  /// The name of the policy. If omitted, the provider will
  /// assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified
  /// prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// The policy document. This is a JSON formatted string.
  required final pulumi.Input<dynamic> policy,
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
    return <String, dynamic>{
      'group': group,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'policy': policy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], (value) => value),
    );
  }
}
