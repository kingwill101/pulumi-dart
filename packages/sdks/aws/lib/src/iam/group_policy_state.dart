// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupPolicy resources.
class const GroupPolicyState({
  /// The IAM group to attach to the policy.
  final pulumi.Input<String?>? group,

  /// The name of the policy. If omitted, the provider will
  /// assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified
  /// prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// The policy document. This is a JSON formatted string.
  final pulumi.Input<dynamic>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'policy': ?policy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], (value) => value),
    );
  }
}
