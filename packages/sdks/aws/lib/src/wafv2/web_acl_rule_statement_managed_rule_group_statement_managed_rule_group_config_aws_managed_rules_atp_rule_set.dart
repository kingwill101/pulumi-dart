// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_atp_rule_set_request_inspection.dart';
import 'web_acl_rule_statement_managed_rule_group_statement_managed_rule_group_config_aws_managed_rules_atp_rule_set_response_inspection.dart';

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSet({
  final pulumi.Input<bool?>? enableRegexInPath,
  required final pulumi.Input<String> loginPath,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetRequestInspection?
  >?
  requestInspection,
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetResponseInspection?
  >?
  responseInspection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableRegexInPath': ?enableRegexInPath,
      'loginPath': loginPath,
      'requestInspection':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetRequestInspection,
            Map<String, dynamic>
          >(requestInspection, (value) => value.toMap()),
      'responseInspection':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetResponseInspection,
            Map<String, dynamic>
          >(responseInspection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRegexInPath: pulumi.decodeOptionalInput(
        map['enableRegexInPath'],
        pulumi.decodeBool,
      ),
      loginPath: pulumi.decodeInput(map['loginPath'], pulumi.decodeString),
      requestInspection: pulumi.decodeOptionalObjectInput(
        map['requestInspection'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetRequestInspection
            .fromMap,
      ),
      responseInspection: pulumi.decodeOptionalObjectInput(
        map['responseInspection'],
        WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAtpRuleSetResponseInspection
            .fromMap,
      ),
    );
  }
}
