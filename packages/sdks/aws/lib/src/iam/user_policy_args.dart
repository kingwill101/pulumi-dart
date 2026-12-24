import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// {@template pulumi_iam_user_policy_user_policy_args_doc}
/// The set of arguments for UserPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_user_policy_user_policy_args_doc}
class const UserPolicyArgs({
  /// The name of the policy. If omitted, the provider will assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// The policy document. This is a JSON formatted string.
  required final pulumi.Input<dynamic> policy,

  /// IAM user to which to attach this policy.
  required final pulumi.Input<String> user,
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
      'name': ?name,
      'namePrefix': ?namePrefix,
      'policy': policy,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], (value) => value),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
