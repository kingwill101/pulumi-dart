// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_security_policy_rule_preconfigured_waf_config_exclusion_request_body.dart';
import 'region_security_policy_rule_preconfigured_waf_config_exclusion_request_cooky.dart';
import 'region_security_policy_rule_preconfigured_waf_config_exclusion_request_header.dart';
import 'region_security_policy_rule_preconfigured_waf_config_exclusion_request_query_param.dart';
import 'region_security_policy_rule_preconfigured_waf_config_exclusion_request_uri.dart';

class const RegionSecurityPolicyRulePreconfiguredWafConfigExclusion({
  /// A list of request body fields to be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody>?
  >?
  requestBodies,

  /// Request cookie whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky>?
  >?
  requestCookies,

  /// Request header whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader>?
  >?
  requestHeaders,

  /// Request query parameter whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Note that the parameter can be in the query string or in the POST body.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
    >?
  >?
  requestQueryParams,

  /// Request URI from the request line to be excluded from inspection during preconfigured WAF evaluation.
  /// When specifying this field, the query or fragment part should be excluded.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri>?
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
      'requestBodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
            >,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
            >,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParams,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
            >,
            List<Map<String, dynamic>>
          >(
            requestUris,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRuleIds': ?targetRuleIds,
      'targetRuleSet': targetRuleSet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestBodies: pulumi.decodeOptionalInput(
        map['requestBodies'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
              .fromMap,
        ),
      ),
      requestCookies: pulumi.decodeOptionalInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
              .fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
              .fromMap,
        ),
      ),
      requestQueryParams: pulumi.decodeOptionalInput(
        map['requestQueryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
              .fromMap,
        ),
      ),
      requestUris: pulumi.decodeOptionalInput(
        map['requestUris'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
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
