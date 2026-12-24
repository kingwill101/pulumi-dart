// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailIdentityPolicy resources.
class const EmailIdentityPolicyState({
  /// Email identity.
  final pulumi.Input<String?>? emailIdentity,

  /// The text of the policy in JSON format.
  final pulumi.Input<String?>? policy,

  /// The name of the policy.
  final pulumi.Input<String?>? policyName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailIdentity': ?emailIdentity,
      'policy': ?policy,
      'policyName': ?policyName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailIdentity: pulumi.decodeOptionalInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
