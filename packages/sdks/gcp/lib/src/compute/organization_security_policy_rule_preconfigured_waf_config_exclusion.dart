// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_rule_preconfigured_waf_config_exclusion_request_cooky.dart';
import 'organization_security_policy_rule_preconfigured_waf_config_exclusion_request_header.dart';
import 'organization_security_policy_rule_preconfigured_waf_config_exclusion_request_query_param.dart';
import 'organization_security_policy_rule_preconfigured_waf_config_exclusion_request_uri.dart';

class const OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusion({
  /// Request cookie whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
    >?
  >?
  requestCookies,

  /// Request header whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
    >?
  >?
  requestHeaders,

  /// Request query parameter whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Note that the parameter can be in the query string or in the POST body.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
    >?
  >?
  requestQueryParams,

  /// Request URI from the request line to be excluded from inspection during preconfigured WAF evaluation.
  /// When specifying this field, the query or fragment part should be excluded.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
    >?
  >?
  requestUris,

  /// A list of target rule IDs under the WAF rule set to apply the preconfigured WAF exclusion.
  /// If omitted, it refers to all the rule IDs under the WAF rule set.
  final pulumi.Input<List<String>?>? targetRuleIds,

  /// Target WAF rule set to apply the preconfigured WAF exclusion.
  required final pulumi.Input<String> targetRuleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestCookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
            >,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParams,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
            >,
            List<Map<String, dynamic>>
          >(
            requestUris,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRuleIds': ?targetRuleIds,
      'targetRuleSet': targetRuleSet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestCookies: pulumi.decodeOptionalInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
              .fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
              .fromMap,
        ),
      ),
      requestQueryParams: pulumi.decodeOptionalInput(
        map['requestQueryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
              .fromMap,
        ),
      ),
      requestUris: pulumi.decodeOptionalInput(
        map['requestUris'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
              .fromMap,
        ),
      ),
      targetRuleIds: pulumi.decodeOptionalInput(
        map['targetRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetRuleSet: pulumi.decodeInput(
        map['targetRuleSet'],
        pulumi.decodeString,
      ),
    );
  }
}
