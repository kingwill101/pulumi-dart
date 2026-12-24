// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exclusion_managed_rule_group_response.dart';

/// Defines a managed rule set for Exclusions.
class const ExclusionManagedRuleSetResponse({
  /// Defines the rule groups to apply to the rule set.
  final pulumi.Input<List<ExclusionManagedRuleGroupResponse>?>? ruleGroups,

  /// Defines the rule set type to use.
  required final pulumi.Input<String> ruleSetType,

  /// Defines the version of the rule set to use.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExclusionManagedRuleGroupResponse>,
            List<Map<String, dynamic>>
          >(
            ruleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ExclusionManagedRuleGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroups: pulumi.decodeOptionalInput(
        map['ruleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ExclusionManagedRuleGroupResponse.fromMap,
        ),
      ),
      ruleSetType: pulumi.decodeInput(map['ruleSetType'], pulumi.decodeString),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
