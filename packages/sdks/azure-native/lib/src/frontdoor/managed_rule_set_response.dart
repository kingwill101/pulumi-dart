// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_exclusion_response.dart';
import 'managed_rule_group_override_response.dart';

/// Defines a managed rule set.
class const ManagedRuleSetResponse({
  /// Describes the exclusions that are applied to all rules in the set.
  final pulumi.Input<List<ManagedRuleExclusionResponse>?>? exclusions,

  /// Defines the rule group overrides to apply to the rule set.
  final pulumi.Input<List<ManagedRuleGroupOverrideResponse>?>?
  ruleGroupOverrides,

  /// Defines the rule set action.
  final pulumi.Input<String?>? ruleSetAction,

  /// Defines the rule set type to use.
  required final pulumi.Input<String> ruleSetType,

  /// Defines the version of the rule set to use.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleExclusionResponse>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleExclusionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleGroupOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleGroupOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            ruleGroupOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleGroupOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSetAction': ?ruleSetAction,
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedRuleExclusionResponse.fromMap,
        ),
      ),
      ruleGroupOverrides: pulumi.decodeOptionalInput(
        map['ruleGroupOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedRuleGroupOverrideResponse.fromMap,
        ),
      ),
      ruleSetAction: pulumi.decodeOptionalInput(
        map['ruleSetAction'],
        pulumi.decodeString,
      ),
      ruleSetType: pulumi.decodeInput(map['ruleSetType'], pulumi.decodeString),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
