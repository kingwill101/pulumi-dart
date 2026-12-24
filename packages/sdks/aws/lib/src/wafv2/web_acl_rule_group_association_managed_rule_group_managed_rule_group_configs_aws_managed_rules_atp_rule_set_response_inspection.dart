// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_response_inspection_body_contains.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_response_inspection_header.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_response_inspection_json.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_response_inspection_status_code.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspection({
  /// Configures inspection of the response body. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionBodyContains?
  >?
  bodyContains,

  /// Configures inspection of the response header. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionHeader?
  >?
  header,

  /// Configures inspection of the response JSON. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionJson?
  >?
  json,

  /// Configures inspection of the response status code. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionStatusCode?
  >?
  statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodyContains':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionBodyContains,
            Map<String, dynamic>
          >(bodyContains, (value) => value.toMap()),
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'json':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionJson,
            Map<String, dynamic>
          >(json, (value) => value.toMap()),
      'statusCode':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionStatusCode,
            Map<String, dynamic>
          >(statusCode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodyContains: pulumi.decodeOptionalObjectInput(
        map['bodyContains'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionBodyContains
            .fromMap,
      ),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionHeader
            .fromMap,
      ),
      json: pulumi.decodeOptionalObjectInput(
        map['json'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionJson
            .fromMap,
      ),
      statusCode: pulumi.decodeOptionalObjectInput(
        map['statusCode'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetResponseInspectionStatusCode
            .fromMap,
      ),
    );
  }
}
