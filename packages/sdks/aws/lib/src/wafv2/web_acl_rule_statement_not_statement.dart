// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement.dart';

class const WebAclRuleStatementNotStatement({
  /// Single statement to negate. Exactly one statement must be specified. The nested statement supports the statement types listed above except `managedRuleGroupStatement`, `rateBasedStatement` and `ruleGroupReferenceStatement`.
  required final pulumi.Input<WebAclRuleStatement> statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statement':
          pulumi.Input.mapInputValue<WebAclRuleStatement, Map<String, dynamic>>(
            statement,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statement: pulumi.decodeObjectInput(
        map['statement'],
        WebAclRuleStatement.fromMap,
      ),
    );
  }
}
