// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_anti_ddos_rule_set_client_side_action_config.dart';

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSet({
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfig?
  >?
  clientSideActionConfig,
  final pulumi.Input<String?>? sensitivityToBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSideActionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfig,
            Map<String, dynamic>
          >(clientSideActionConfig, (value) => value.toMap()),
      'sensitivityToBlock': ?sensitivityToBlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSideActionConfig: pulumi.decodeOptionalObjectInput(
        map['clientSideActionConfig'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfig
            .fromMap,
      ),
      sensitivityToBlock: pulumi.decodeOptionalInput(
        map['sensitivityToBlock'],
        pulumi.decodeString,
      ),
    );
  }
}
