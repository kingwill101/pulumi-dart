// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exception_entry.dart';
import 'managed_rule_set.dart';
import 'owasp_crs_exclusion_entry.dart';

/// Allow to exclude some variable satisfy the condition for the WAF check.
class const ManagedRulesDefinition({
  /// The exceptions that are applied on the policy.
  final pulumi.Input<List<ExceptionEntry>?>? exceptions,

  /// The Exclusions that are applied on the policy.
  final pulumi.Input<List<OwaspCrsExclusionEntry>?>? exclusions,

  /// The managed rule sets that are associated with the policy.
  required final pulumi.Input<List<ManagedRuleSet>> managedRuleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExceptionEntry>,
            List<Map<String, dynamic>>
          >(
            exceptions,
            (value) =>
                pulumi.Input.encodeList<ExceptionEntry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<OwaspCrsExclusionEntry>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  OwaspCrsExclusionEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedRuleSets':
          pulumi.Input.mapInputValue<
            List<ManagedRuleSet>,
            List<Map<String, dynamic>>
          >(
            managedRuleSets,
            (value) =>
                pulumi.Input.encodeList<ManagedRuleSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptions: pulumi.decodeOptionalInput(
        map['exceptions'],
        (value) => pulumi.decodeObjectList(value, ExceptionEntry.fromMap),
      ),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) =>
            pulumi.decodeObjectList(value, OwaspCrsExclusionEntry.fromMap),
      ),
      managedRuleSets: pulumi.decodeInput(
        map['managedRuleSets'],
        (value) => pulumi.decodeObjectList(value, ManagedRuleSet.fromMap),
      ),
    );
  }
}
