// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_request_inspection.dart';
import 'web_acl_rule_group_association_managed_rule_group_managed_rule_group_configs_aws_managed_rules_acfp_rule_set_response_inspection.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSet({
  /// Path of the account creation endpoint for your application. This is the page on your website that accepts the completed registration form for a new user. This page must accept POST requests.
  required final pulumi.Input<String> creationPath,

  /// Whether or not to allow the use of regular expressions in the login page path.
  final pulumi.Input<bool?>? enableRegexInPath,

  /// Path of the account registration endpoint for your application. This is the page on your website that presents the registration form to new users. This page must accept GET text/html requests.
  required final pulumi.Input<String> registrationPagePath,

  /// Criteria for inspecting login requests, used by the ACFP rule group to validate credentials usage. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspection?
  >?
  requestInspection,

  /// Criteria for inspecting responses to login requests, used by the ATP rule group to track login failure rates. Note that Response Inspection is available only on web ACLs that protect CloudFront distributions. See below.
  final pulumi.Input<
    WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspection?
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
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspection,
            Map<String, dynamic>
          >(requestInspection, (value) => value.toMap()),
      'responseInspection':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspection,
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
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspection
            .fromMap,
      ),
      responseInspection: pulumi.decodeOptionalObjectInput(
        map['responseInspection'],
        WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspection
            .fromMap,
      ),
    );
  }
}
