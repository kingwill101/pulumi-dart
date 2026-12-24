// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_settings_response.dart';
import 'role_management_policy_rule_target_response.dart';

/// The role management policy approval rule.
class const RoleManagementPolicyApprovalRuleResponse({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyApprovalRule'.
  required final pulumi.Input<String> ruleType,

  /// The approval setting
  final pulumi.Input<ApprovalSettingsResponse?>? setting,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTargetResponse?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ruleType': ruleType,
      'setting':
          ?pulumi.Input.mapOptionalInputValue<
            ApprovalSettingsResponse,
            Map<String, dynamic>
          >(setting, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTargetResponse,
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
        ApprovalSettingsResponse.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTargetResponse.fromMap,
      ),
    );
  }
}
