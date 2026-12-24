// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementNotStatement({
  /// Statement to negate. You can use any statement that can be nested. See Statement above for details.
  required final pulumi.Input<List<RuleGroupRuleStatement>> statements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statements':
          pulumi.Input.mapInputValue<
            List<RuleGroupRuleStatement>,
            List<Map<String, dynamic>>
          >(
            statements,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statements: pulumi.decodeInput(
        map['statements'],
        (value) =>
            pulumi.decodeObjectList(value, RuleGroupRuleStatement.fromMap),
      ),
    );
  }
}
