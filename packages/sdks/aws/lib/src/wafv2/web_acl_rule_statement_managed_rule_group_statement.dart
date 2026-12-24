// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_scope_down_statement.dart';

class const WebAclRuleStatementManagedRuleGroupStatement({
  final pulumi.Input<
    List<WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfig>?
  >?
  managedRuleGroupConfigs,

  /// Name of the managed rule group.
  required final pulumi.Input<String> name,

  /// Override actions for specific rules within the managed rule group. See Rule Action Override below.
  final pulumi.Input<
    List<WebAclRuleStatementManagedRuleGroupStatementRuleActionOverride>?
  >?
  ruleActionOverrides,

  /// Additional statement to narrow the scope of requests that the managed rule group evaluates. See Scope Down Statement below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement?
  >?
  scopeDownStatement,

  /// Name of the managed rule group vendor (e.g., "AWS").
  required final pulumi.Input<String> vendorName,

  /// Version of the managed rule group.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRuleGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfig
            >,
            List<Map<String, dynamic>>
          >(
            managedRuleGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'ruleActionOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementManagedRuleGroupStatementRuleActionOverride
            >,
            List<Map<String, dynamic>>
          >(
            ruleActionOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementManagedRuleGroupStatementRuleActionOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scopeDownStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement,
            Map<String, dynamic>
          >(scopeDownStatement, (value) => value.toMap()),
      'vendorName': vendorName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRuleGroupConfigs: pulumi.decodeOptionalInput(
        map['managedRuleGroupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfig
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ruleActionOverrides: pulumi.decodeOptionalInput(
        map['ruleActionOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementManagedRuleGroupStatementRuleActionOverride
              .fromMap,
        ),
      ),
      scopeDownStatement: pulumi.decodeOptionalObjectInput(
        map['scopeDownStatement'],
        WebAclRuleStatementManagedRuleGroupStatementScopeDownStatement.fromMap,
      ),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
