// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_managed_rules_exclusion_excluded_rule_set.dart';

class const PolicyManagedRulesExclusion({
  /// One or more `excludedRuleSet` block defined below.
  final pulumi.Input<PolicyManagedRulesExclusionExcludedRuleSet?>?
  excludedRuleSet,

  /// The name of the Match Variable. Possible values: `RequestArgKeys`, `RequestArgNames`, `RequestArgValues`, `RequestCookieKeys`, `RequestCookieNames`, `RequestCookieValues`, `RequestHeaderKeys`, `RequestHeaderNames`, `RequestHeaderValues`.
  required final pulumi.Input<String> matchVariable,

  /// Describes field of the matchVariable collection.
  required final pulumi.Input<String> selector,

  /// Describes operator to be matched. Possible values: `Contains`, `EndsWith`, `Equals`, `EqualsAny`, `StartsWith`.
  required final pulumi.Input<String> selectorMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyManagedRulesExclusionExcludedRuleSet,
            Map<String, dynamic>
          >(excludedRuleSet, (value) => value.toMap()),
      'matchVariable': matchVariable,
      'selector': selector,
      'selectorMatchOperator': selectorMatchOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedRuleSet: pulumi.decodeOptionalObjectInput(
        map['excludedRuleSet'],
        PolicyManagedRulesExclusionExcludedRuleSet.fromMap,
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
