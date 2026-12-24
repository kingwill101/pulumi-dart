// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_email_identity_policy_email_identity_policy_args_doc}
/// The set of arguments for EmailIdentityPolicy.
/// {@endtemplate}
/// {@macro pulumi_sesv2_email_identity_policy_email_identity_policy_args_doc}
class const EmailIdentityPolicyArgs({
  /// Email identity.
  required final pulumi.Input<String> emailIdentity,

  /// The text of the policy in JSON format.
  required final pulumi.Input<String> policy,

  /// The name of the policy.
  required final pulumi.Input<String> policyName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailIdentity': emailIdentity,
      'policy': policy,
      'policyName': policyName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailIdentity: pulumi.decodeInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
