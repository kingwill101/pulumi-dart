// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_rule_target.dart';

/// The role management policy enablement rule.
class const RoleManagementPolicyEnablementRule({
  /// The list of enabled rules.
  final pulumi.Input<List<dynamic>?>? enabledRules,

  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyEnablementRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledRules': ?enabledRules,
      'id': ?id,
      'ruleType': ruleType,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledRules: pulumi.decodeOptionalInput(
        map['enabledRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTarget.fromMap,
      ),
    );
  }
}
