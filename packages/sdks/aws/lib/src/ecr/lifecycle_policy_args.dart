import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_document.dart';

/// {@template pulumi_ecr_lifecycle_policy_lifecycle_policy_args_doc}
/// The set of arguments for LifecyclePolicy.
/// {@endtemplate}
/// {@macro pulumi_ecr_lifecycle_policy_lifecycle_policy_args_doc}
class const LifecyclePolicyArgs({
  /// The policy document. This is a JSON formatted string. See more details about [Policy Parameters](http://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html#lifecycle_policy_parameters) in the official AWS docs. Consider using the `aws.ecr.getLifecyclePolicyDocument` dataSource to generate/manage the JSON document used for the `policy` argument.
  required final pulumi.Input<dynamic> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the repository to apply the policy.
  required final pulumi.Input<String> repository,
}) {
  /// Typed view of [policy].
  pulumi.Output<pulumi.Union<String, LifecyclePolicyDocument>>
  get policyValue =>
      policy.toOutput().apply<pulumi.Union<String, LifecyclePolicyDocument>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, LifecyclePolicyDocument>.fromT0(
            item,
          ),
          LifecyclePolicyDocument item =>
            pulumi.Union<String, LifecyclePolicyDocument>.fromT1(item),
          Map item => pulumi.Union<String, LifecyclePolicyDocument>.fromT1(
            pulumi.decodeObject(item, LifecyclePolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for policy'),
        },
      );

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
