// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pimonly_mode_settings_response.dart';
import 'role_management_policy_rule_target_response.dart';

/// The role management policy PIM only mode rule.
class const RoleManagementPolicyPimOnlyModeRuleResponse({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The PIM Only Mode settings
  final pulumi.Input<PIMOnlyModeSettingsResponse?>? pimOnlyModeSettings,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyPimOnlyModeRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTargetResponse?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'pimOnlyModeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PIMOnlyModeSettingsResponse,
            Map<String, dynamic>
          >(pimOnlyModeSettings, (value) => value.toMap()),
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
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      pimOnlyModeSettings: pulumi.decodeOptionalObjectInput(
        map['pimOnlyModeSettings'],
        PIMOnlyModeSettingsResponse.fromMap,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTargetResponse.fromMap,
      ),
    );
  }
}
