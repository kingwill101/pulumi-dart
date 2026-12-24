// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exclusion_managed_rule.dart';

/// Defines a managed rule group to use for exclusion.
class const ExclusionManagedRuleGroup({
  /// The managed rule group for exclusion.
  required final pulumi.Input<String> ruleGroupName,

  /// List of rules that will be excluded. If none specified, all rules in the group will be excluded.
  final pulumi.Input<List<ExclusionManagedRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroupName': ruleGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExclusionManagedRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ExclusionManagedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ExclusionManagedRule.fromMap),
      ),
    );
  }
}
