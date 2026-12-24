// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_rule_target_response.dart';

/// The role management policy enablement rule.
class const RoleManagementPolicyEnablementRuleResponse({
  /// The list of enabled rules.
  final pulumi.Input<List<String>?>? enabledRules,

  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyEnablementRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTargetResponse?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledRules': ?enabledRules,
      'id': ?id,
      'ruleType': ruleType,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTargetResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledRules: pulumi.decodeOptionalInput(
        map['enabledRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTargetResponse.fromMap,
      ),
    );
  }
}
