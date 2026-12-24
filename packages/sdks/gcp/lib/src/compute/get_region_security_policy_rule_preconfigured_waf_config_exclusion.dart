// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_security_policy_rule_preconfigured_waf_config_exclusion_request_body.dart';
import 'get_region_security_policy_rule_preconfigured_waf_config_exclusion_request_cooky.dart';
import 'get_region_security_policy_rule_preconfigured_waf_config_exclusion_request_header.dart';
import 'get_region_security_policy_rule_preconfigured_waf_config_exclusion_request_query_param.dart';
import 'get_region_security_policy_rule_preconfigured_waf_config_exclusion_request_uri.dart';

class const GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusion({
  /// A list of request body fields to be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody>
  >
  requestBodies,

  /// Request cookie whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky>
  >
  requestCookies,

  /// Request header whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<
      GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
    >
  >
  requestHeaders,

  /// Request query parameter whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Note that the parameter can be in the query string or in the POST body.
  required final pulumi.Input<
    List<
      GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
    >
  >
  requestQueryParams,

  /// Request URI from the request line to be excluded from inspection during preconfigured WAF evaluation.
  /// When specifying this field, the query or fragment part should be excluded.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri>
  >
  requestUris,

  /// A list of target rule IDs under the WAF rule set to apply the preconfigured WAF exclusion.
  /// If omitted, it refers to all the rule IDs under the WAF rule set.
  required final pulumi.Input<List<String>> targetRuleIds,

  /// Target WAF rule set to apply the preconfigured WAF exclusion.
  required final pulumi.Input<String> targetRuleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestBodies':
          pulumi.Input.mapInputValue<
            List<
              GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
            >,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCookies':
          pulumi.Input.mapInputValue<
            List<
              GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
            >,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          pulumi.Input.mapInputValue<
            List<
              GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParams':
          pulumi.Input.mapInputValue<
            List<
              GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParams,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUris':
          pulumi.Input.mapInputValue<
            List<
              GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
            >,
            List<Map<String, dynamic>>
          >(
            requestUris,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRuleIds': targetRuleIds,
      'targetRuleSet': targetRuleSet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestBodies: pulumi.decodeInput(
        map['requestBodies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
              .fromMap,
        ),
      ),
      requestCookies: pulumi.decodeInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
              .fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
              .fromMap,
        ),
      ),
      requestQueryParams: pulumi.decodeInput(
        map['requestQueryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
              .fromMap,
        ),
      ),
      requestUris: pulumi.decodeInput(
        map['requestUris'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
              .fromMap,
        ),
      ),
      targetRuleIds: pulumi.decodeInput(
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
