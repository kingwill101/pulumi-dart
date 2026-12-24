// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flags_result_rule_condition_clause_clause_clause_clause_clause.dart';

class const GetFlagshipFlagsResultRuleConditionClauseClauseClauseClause({
  required final pulumi.Input<String> attribute,
  required final pulumi.Input<
    List<GetFlagshipFlagsResultRuleConditionClauseClauseClauseClauseClause>
  >
  clauses,

  /// Available values: "AND", "OR".
  required final pulumi.Input<String> logicalOperator,

  /// Available values: "equals", "not*equals", "greater*than", "less*than", "greater*than*or*equals", "less*than*or*equals", "contains", "starts*with", "ends*with", "in", "not*in", "has", "notHas".
  required final pulumi.Input<String> operator,

  /// Value to compare against the context attribute. Must be an array for `in` and `notIn`; numeric and ISO-8601 datetime strings are accepted by the ordering operators.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attribute': attribute,
      'clauses':
          pulumi.Input.mapInputValue<
            List<
              GetFlagshipFlagsResultRuleConditionClauseClauseClauseClauseClause
            >,
            List<Map<String, dynamic>>
          >(
            clauses,
            (value) =>
                pulumi.Input.encodeList<
                  GetFlagshipFlagsResultRuleConditionClauseClauseClauseClauseClause,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalOperator': logicalOperator,
      'operator': operator,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
      clauses: pulumi.decodeInput(
        map['clauses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFlagshipFlagsResultRuleConditionClauseClauseClauseClauseClause
              .fromMap,
        ),
      ),
      logicalOperator: pulumi.decodeInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
