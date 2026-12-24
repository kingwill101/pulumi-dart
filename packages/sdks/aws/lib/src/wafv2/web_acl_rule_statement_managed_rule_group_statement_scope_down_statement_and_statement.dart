// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_scope_down_statement.dart';

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementAndStatement({
  /// List of statements to combine. At least two statements are required. Each nested statement supports the statement types listed above except `andStatement`, `managedRuleGroupStatement`, `rateBasedStatement` and `ruleGroupReferenceStatement`.
  required final pulumi.Input<
    List<WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement>
  >
  statements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statements':
          pulumi.Input.mapInputValue<
            List<
              WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement
            >,
            List<Map<String, dynamic>>
          >(
            statements,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statements: pulumi.decodeInput(
        map['statements'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement
              .fromMap,
        ),
      ),
    );
  }
}
