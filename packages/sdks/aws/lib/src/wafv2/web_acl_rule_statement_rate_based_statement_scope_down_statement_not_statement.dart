// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementNotStatement({
  /// Single statement to negate. Exactly one statement must be specified. The nested statement supports the statement types listed above except `managedRuleGroupStatement`, `rateBasedStatement` and `ruleGroupReferenceStatement`.
  required final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatement
  >
  statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statement':
          pulumi.Input.mapInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatement,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statement: pulumi.decodeObjectInput(
        map['statement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatement.fromMap,
      ),
    );
  }
}
