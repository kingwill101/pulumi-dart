// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_rule_action_override_action_to_use.dart';

class const WebAclRuleStatementManagedRuleGroupStatementRuleActionOverride({
  /// Override action to use for the rule. See Action below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUse?
  >?
  actionToUse,

  /// Name of the rule to override.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionToUse':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUse,
            Map<String, dynamic>
          >(actionToUse, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionToUse: pulumi.decodeOptionalObjectInput(
        map['actionToUse'],
        WebAclRuleStatementManagedRuleGroupStatementRuleActionOverrideActionToUse
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
