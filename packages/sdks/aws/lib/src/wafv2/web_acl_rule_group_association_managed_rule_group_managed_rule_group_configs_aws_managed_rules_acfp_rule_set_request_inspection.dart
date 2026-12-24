// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection_address_fields.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection_email_field.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection_password_field.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection_phone_number_fields.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection_username_field.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspection({
  /// Names of the fields in the request payload that contain your customer's primary physical address. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionAddressFields?
  >?
  addressFields,

  /// Name of the field in the request payload that contains your customer's email. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionEmailField?
  >?
  emailField,
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPasswordField?
  >?
  passwordField,

  /// Payload type for inspection, either JSON or FORM_ENCODED.
  required final pulumi.Input<String> payloadType,

  /// Names of the fields in the request payload that contain your customer's primary phone number. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPhoneNumberFields?
  >?
  phoneNumberFields,
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionUsernameField?
  >?
  usernameField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFields':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionAddressFields,
            Map<String, dynamic>
          >(addressFields, (value) => value.toMap()),
      'emailField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionEmailField,
            Map<String, dynamic>
          >(emailField, (value) => value.toMap()),
      'passwordField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPasswordField,
            Map<String, dynamic>
          >(passwordField, (value) => value.toMap()),
      'payloadType': payloadType,
      'phoneNumberFields':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPhoneNumberFields,
            Map<String, dynamic>
          >(phoneNumberFields, (value) => value.toMap()),
      'usernameField':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionUsernameField,
            Map<String, dynamic>
          >(usernameField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFields: pulumi.decodeOptionalObjectInput(
        map['addressFields'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionAddressFields
            .fromMap,
      ),
      emailField: pulumi.decodeOptionalObjectInput(
        map['emailField'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionEmailField
            .fromMap,
      ),
      passwordField: pulumi.decodeOptionalObjectInput(
        map['passwordField'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPasswordField
            .fromMap,
      ),
      payloadType: pulumi.decodeInput(map['payloadType'], pulumi.decodeString),
      phoneNumberFields: pulumi.decodeOptionalObjectInput(
        map['phoneNumberFields'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPhoneNumberFields
            .fromMap,
      ),
      usernameField: pulumi.decodeOptionalObjectInput(
        map['usernameField'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionUsernameField
            .fromMap,
      ),
    );
  }
}
