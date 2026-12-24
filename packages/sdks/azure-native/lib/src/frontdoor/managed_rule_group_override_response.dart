// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_exclusion_response.dart';
import 'managed_rule_override_response.dart';

/// Defines a managed rule group override setting.
class const ManagedRuleGroupOverrideResponse({
  /// Describes the exclusions that are applied to all rules in the group.
  final pulumi.Input<List<ManagedRuleExclusionResponse>?>? exclusions,

  /// Describes the managed rule group to override.
  required final pulumi.Input<String> ruleGroupName,

  /// List of rules that will be disabled. If none specified, all rules in the group will be disabled.
  final pulumi.Input<List<ManagedRuleOverrideResponse>?>? rules,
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
      'ruleGroupName': ruleGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleOverrideResponse.fromMap),
      ),
    );
  }
}
