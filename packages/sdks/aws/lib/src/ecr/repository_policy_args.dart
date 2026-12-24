// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_repository_policy_repository_policy_args_doc}
/// The set of arguments for RepositoryPolicy.
/// {@endtemplate}
/// {@macro pulumi_ecr_repository_policy_repository_policy_args_doc}
class const RepositoryPolicyArgs({
  /// The policy document. This is a JSON formatted string.
  required final pulumi.Input<dynamic> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the repository to apply the policy.
  required final pulumi.Input<String> repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'repository': repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
    );
  }
}
