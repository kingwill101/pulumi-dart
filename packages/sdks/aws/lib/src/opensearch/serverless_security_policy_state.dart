// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServerlessSecurityPolicy resources.
class const ServerlessSecurityPolicyState({
  /// Description of the policy. Typically used to store information about the permissions defined in the policy.
  final pulumi.Input<String?>? description,

  /// Name of the policy.
  final pulumi.Input<String?>? name,

  /// JSON policy document to use as the content for the new policy
  final pulumi.Input<String?>? policy,

  /// Version of the policy.
  final pulumi.Input<String?>? policyVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of security policy. One of `encryption` or `network`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'policy': ?policy,
      'policyVersion': ?policyVersion,
      'region': ?region,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyVersion: pulumi.decodeOptionalInput(
        map['policyVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
