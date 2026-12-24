// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rule_group_reference_statement_rule_action_override_action_to_use.dart';

class const WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverride({
  /// Override action to use for the rule. See Action below.
  final pulumi.Input<
    WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverrideActionToUse?
  >?
  actionToUse,

  /// Name of the rule to override.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionToUse':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverrideActionToUse,
            Map<String, dynamic>
          >(actionToUse, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionToUse: pulumi.decodeOptionalObjectInput(
        map['actionToUse'],
        WebAclRuleStatementRuleGroupReferenceStatementRuleActionOverrideActionToUse
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
