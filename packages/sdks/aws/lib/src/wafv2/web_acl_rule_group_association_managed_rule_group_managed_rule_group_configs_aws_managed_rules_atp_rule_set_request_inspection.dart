// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_request_inspection_password_field.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_atp_rule_set_request_inspection_username_field.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspection({
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionPasswordField?
  >?
  passwordField,

  /// Payload type for inspection, either JSON or FORM_ENCODED.
  required final pulumi.Input<String> payloadType,
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionUsernameField?
  >?
  usernameField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionPasswordField,
            Map<String, dynamic>
          >(passwordField, (value) => value.toMap()),
      'payloadType': payloadType,
      'usernameField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionUsernameField,
            Map<String, dynamic>
          >(usernameField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordField: pulumi.decodeOptionalObjectInput(
        map['passwordField'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionPasswordField
            .fromMap,
      ),
      payloadType: pulumi.decodeInput(map['payloadType'], pulumi.decodeString),
      usernameField: pulumi.decodeOptionalObjectInput(
        map['usernameField'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAtpRuleSetRequestInspectionUsernameField
            .fromMap,
      ),
    );
  }
}
