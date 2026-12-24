// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pimonly_mode_settings.dart';
import 'role_management_policy_rule_target.dart';

/// The role management policy PIM only mode rule.
class const RoleManagementPolicyPimOnlyModeRule({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The PIM Only Mode settings
  final pulumi.Input<PIMOnlyModeSettings?>? pimOnlyModeSettings,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyPimOnlyModeRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'pimOnlyModeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PIMOnlyModeSettings,
            Map<String, dynamic>
          >(pimOnlyModeSettings, (value) => value.toMap()),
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
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      pimOnlyModeSettings: pulumi.decodeOptionalObjectInput(
        map['pimOnlyModeSettings'],
        PIMOnlyModeSettings.fromMap,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTarget.fromMap,
      ),
    );
  }
}
