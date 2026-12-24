// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_acfp_rule_set_request_inspection.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_acfp_rule_set_response_inspection.dart';

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSet({
  required final pulumi.Input<String> creationPath,
  final pulumi.Input<bool?>? enableRegexInPath,
  required final pulumi.Input<String> registrationPagePath,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetRequestInspection?
  >?
  requestInspection,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetResponseInspection?
  >?
  responseInspection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationPath': creationPath,
      'enableRegexInPath': ?enableRegexInPath,
      'registrationPagePath': registrationPagePath,
      'requestInspection':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetRequestInspection,
            Map<String, dynamic>
          >(requestInspection, (value) => value.toMap()),
      'responseInspection':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetResponseInspection,
            Map<String, dynamic>
          >(responseInspection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationPath: pulumi.decodeInput(
        map['creationPath'],
        pulumi.decodeString,
      ),
      enableRegexInPath: pulumi.decodeOptionalInput(
        map['enableRegexInPath'],
        pulumi.decodeBool,
      ),
      registrationPagePath: pulumi.decodeInput(
        map['registrationPagePath'],
        pulumi.decodeString,
      ),
      requestInspection: pulumi.decodeOptionalObjectInput(
        map['requestInspection'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetRequestInspection
            .fromMap,
      ),
      responseInspection: pulumi.decodeOptionalObjectInput(
        map['responseInspection'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetResponseInspection
            .fromMap,
      ),
    );
  }
}
