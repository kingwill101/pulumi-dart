// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flagship_flag_rule_condition_clause_clause_clause_clause_clause.dart';

class const FlagshipFlagRuleConditionClauseClauseClauseClause({
  final pulumi.Input<String?>? attribute,
  final pulumi.Input<
    List<FlagshipFlagRuleConditionClauseClauseClauseClauseClause>?
  >?
  clauses,

  /// Available values: "AND", "OR".
  final pulumi.Input<String?>? logicalOperator,

  /// Available values: "equals", "not*equals", "greater*than", "less*than", "greater*than*or*equals", "less*than*or*equals", "contains", "starts*with", "ends*with", "in", "not*in", "has", "notHas".
  final pulumi.Input<String?>? operator,

  /// Value to compare against the context attribute. Must be an array for `in` and `notIn`; numeric and ISO-8601 datetime strings are accepted by the ordering operators.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attribute': ?attribute,
      'clauses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlagshipFlagRuleConditionClauseClauseClauseClauseClause>,
            List<Map<String, dynamic>>
          >(
            clauses,
            (value) =>
                pulumi.Input.encodeList<
                  FlagshipFlagRuleConditionClauseClauseClauseClauseClause,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalOperator': ?logicalOperator,
      'operator': ?operator,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
      clauses: pulumi.decodeOptionalInput(
        map['clauses'],
        (value) => pulumi.decodeObjectList(
          value,
          FlagshipFlagRuleConditionClauseClauseClauseClauseClause.fromMap,
        ),
      ),
      logicalOperator: pulumi.decodeOptionalInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
