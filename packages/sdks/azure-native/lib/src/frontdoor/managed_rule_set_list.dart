// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set.dart';
import 'managed_rule_set_exception_list.dart';

/// Defines the list of managed rule sets for the policy.
class const ManagedRuleSetList({
  /// List of exceptions applied on the managed rule sets.
  final pulumi.Input<ManagedRuleSetExceptionList?>? exceptionsList,

  /// List of rule sets.
  final pulumi.Input<List<ManagedRuleSet>?>? managedRuleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptionsList':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedRuleSetExceptionList,
            Map<String, dynamic>
          >(exceptionsList, (value) => value.toMap()),
      'managedRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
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
      exceptionsList: pulumi.decodeOptionalObjectInput(
        map['exceptionsList'],
        ManagedRuleSetExceptionList.fromMap,
      ),
      managedRuleSets: pulumi.decodeOptionalInput(
        map['managedRuleSets'],
        (value) => pulumi.decodeObjectList(value, ManagedRuleSet.fromMap),
      ),
    );
  }
}
