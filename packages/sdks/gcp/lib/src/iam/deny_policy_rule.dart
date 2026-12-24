// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deny_policy_rule_deny_rule.dart';

class const DenyPolicyRule({
  /// A deny rule in an IAM deny policy.
  /// Structure is documented below.
  final pulumi.Input<DenyPolicyRuleDenyRule?>? denyRule,

  /// The description of the rule.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denyRule':
          ?pulumi.Input.mapOptionalInputValue<
            DenyPolicyRuleDenyRule,
            Map<String, dynamic>
          >(denyRule, (value) => value.toMap()),
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denyRule: pulumi.decodeOptionalObjectInput(
        map['denyRule'],
        DenyPolicyRuleDenyRule.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
