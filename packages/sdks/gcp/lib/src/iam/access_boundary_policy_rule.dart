// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_boundary_policy_rule_access_boundary_rule.dart';

class const AccessBoundaryPolicyRule({
  /// An access boundary rule in an IAM policy.
  /// Structure is documented below.
  final pulumi.Input<AccessBoundaryPolicyRuleAccessBoundaryRule?>?
  accessBoundaryRule,

  /// The description of the rule.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessBoundaryRule':
          ?pulumi.Input.mapOptionalInputValue<
            AccessBoundaryPolicyRuleAccessBoundaryRule,
            Map<String, dynamic>
          >(accessBoundaryRule, (value) => value.toMap()),
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessBoundaryRule: pulumi.decodeOptionalObjectInput(
        map['accessBoundaryRule'],
        AccessBoundaryPolicyRuleAccessBoundaryRule.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
