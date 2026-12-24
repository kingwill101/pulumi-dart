// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_identity_policy_identity_policy_args_doc}
/// The set of arguments for IdentityPolicy.
/// {@endtemplate}
/// {@macro pulumi_ses_identity_policy_identity_policy_args_doc}
class const IdentityPolicyArgs({
  /// Name or ARN of the SES Identity.
  required final pulumi.Input<String> identity,

  /// Name of the policy.
  final pulumi.Input<String?>? name,

  /// JSON string of the policy.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'name': ?name,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
