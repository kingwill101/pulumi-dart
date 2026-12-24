// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_settings.dart';
import 'role_management_policy_rule_target.dart';

/// The role management policy approval rule.
class const RoleManagementPolicyApprovalRule({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyApprovalRule'.
  required final pulumi.Input<String> ruleType,

  /// The approval setting
  final pulumi.Input<ApprovalSettings?>? setting,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ruleType': ruleType,
      'setting':
          ?pulumi.Input.mapOptionalInputValue<
            ApprovalSettings,
            Map<String, dynamic>
          >(setting, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      setting: pulumi.decodeOptionalObjectInput(
        map['setting'],
        ApprovalSettings.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTarget.fromMap,
      ),
    );
  }
}
