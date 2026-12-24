// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_managed_rules_exclusion.dart';
import 'policy_managed_rules_managed_rule_set.dart';

class const PolicyManagedRules({
  /// One or more `exclusion` block defined below.
  final pulumi.Input<List<PolicyManagedRulesExclusion>?>? exclusions,

  /// One or more `managedRuleSet` block defined below.
  required final pulumi.Input<List<PolicyManagedRulesManagedRuleSet>>
  managedRuleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyManagedRulesExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyManagedRulesExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedRuleSets':
          pulumi.Input.mapInputValue<
            List<PolicyManagedRulesManagedRuleSet>,
            List<Map<String, dynamic>>
          >(
            managedRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyManagedRulesManagedRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyManagedRulesExclusion.fromMap),
      ),
      managedRuleSets: pulumi.decodeInput(
        map['managedRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyManagedRulesManagedRuleSet.fromMap,
        ),
      ),
    );
  }
}
