// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exclusion_managed_rule_set_response.dart';

/// Allow to exclude some variable satisfy the condition for the WAF check.
class const OwaspCrsExclusionEntryResponse({
  /// The managed rule sets that are associated with the exclusion.
  final pulumi.Input<List<ExclusionManagedRuleSetResponse>?>?
  exclusionManagedRuleSets,

  /// The variable to be excluded.
  required final pulumi.Input<String> matchVariable,

  /// When matchVariable is a collection, operator used to specify which elements in the collection this exclusion applies to.
  required final pulumi.Input<String> selector,

  /// When matchVariable is a collection, operate on the selector to specify which elements in the collection this exclusion applies to.
  required final pulumi.Input<String> selectorMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionManagedRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExclusionManagedRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            exclusionManagedRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ExclusionManagedRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchVariable': matchVariable,
      'selector': selector,
      'selectorMatchOperator': selectorMatchOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionManagedRuleSets: pulumi.decodeOptionalInput(
        map['exclusionManagedRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          ExclusionManagedRuleSetResponse.fromMap,
        ),
      ),
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
      selectorMatchOperator: pulumi.decodeInput(
        map['selectorMatchOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
