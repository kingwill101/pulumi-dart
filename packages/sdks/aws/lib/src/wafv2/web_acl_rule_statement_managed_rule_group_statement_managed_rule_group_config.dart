// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_acfp_rule_set.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_anti_ddos_rule_set.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_atp_rule_set.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_bot_control_rule_set.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_password_field.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_username_field.dart';

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfig({
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSet?
  >?
  awsManagedRulesAcfpRuleSet,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSet?
  >?
  awsManagedRulesAntiDdosRuleSet,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSet?
  >?
  awsManagedRulesAtpRuleSet,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesBotControlRuleSet?
  >?
  awsManagedRulesBotControlRuleSet,
  final pulumi.Input<String?>? loginPath,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigPasswordField?
  >?
  passwordField,
  final pulumi.Input<String?>? payloadType,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigUsernameField?
  >?
  usernameField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsManagedRulesAcfpRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSet,
            Map<String, dynamic>
          >(awsManagedRulesAcfpRuleSet, (value) => value.toMap()),
      'awsManagedRulesAntiDdosRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSet,
            Map<String, dynamic>
          >(awsManagedRulesAntiDdosRuleSet, (value) => value.toMap()),
      'awsManagedRulesAtpRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSet,
            Map<String, dynamic>
          >(awsManagedRulesAtpRuleSet, (value) => value.toMap()),
      'awsManagedRulesBotControlRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesBotControlRuleSet,
            Map<String, dynamic>
          >(awsManagedRulesBotControlRuleSet, (value) => value.toMap()),
      'loginPath': ?loginPath,
      'passwordField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigPasswordField,
            Map<String, dynamic>
          >(passwordField, (value) => value.toMap()),
      'payloadType': ?payloadType,
      'usernameField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigUsernameField,
            Map<String, dynamic>
          >(usernameField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsManagedRulesAcfpRuleSet: pulumi.decodeOptionalObjectInput(
        map['awsManagedRulesAcfpRuleSet'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSet
            .fromMap,
      ),
      awsManagedRulesAntiDdosRuleSet: pulumi.decodeOptionalObjectInput(
        map['awsManagedRulesAntiDdosRuleSet'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSet
            .fromMap,
      ),
      awsManagedRulesAtpRuleSet: pulumi.decodeOptionalObjectInput(
        map['awsManagedRulesAtpRuleSet'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSet
            .fromMap,
      ),
      awsManagedRulesBotControlRuleSet: pulumi.decodeOptionalObjectInput(
        map['awsManagedRulesBotControlRuleSet'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesBotControlRuleSet
            .fromMap,
      ),
      loginPath: pulumi.decodeOptionalInput(
        map['loginPath'],
        pulumi.decodeString,
      ),
      passwordField: pulumi.decodeOptionalObjectInput(
        map['passwordField'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigPasswordField
            .fromMap,
      ),
      payloadType: pulumi.decodeOptionalInput(
        map['payloadType'],
        pulumi.decodeString,
      ),
      usernameField: pulumi.decodeOptionalObjectInput(
        map['usernameField'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigUsernameField
            .fromMap,
      ),
    );
  }
}
