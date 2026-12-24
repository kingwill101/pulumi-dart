// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_preconfigured_waf_config_exclusion_request_body.dart';
import 'get_security_policy_rule_preconfigured_waf_config_exclusion_request_cooky.dart';
import 'get_security_policy_rule_preconfigured_waf_config_exclusion_request_header.dart';
import 'get_security_policy_rule_preconfigured_waf_config_exclusion_request_query_param.dart';
import 'get_security_policy_rule_preconfigured_waf_config_exclusion_request_uri.dart';

class const GetSecurityPolicyRulePreconfiguredWafConfigExclusion({
  /// A list of request body fields to be excluded from inspection during\npreconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody>
  >
  requestBodies,

  /// Request cookie whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky>
  >
  requestCookies,

  /// Request header whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader>
  >
  requestHeaders,

  /// Request query parameter whose value will be excluded from inspection during preconfigured WAF evaluation.  Note that the parameter can be in the query string or in the POST body.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam>
  >
  requestQueryParams,

  /// Request URI from the request line to be excluded from inspection during preconfigured WAF evaluation. When specifying this field, the query or fragment part should be excluded.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri>
  >
  requestUris,

  /// A list of target rule IDs under the WAF rule set to apply the preconfigured WAF exclusion. If omitted, it refers to all the rule IDs under the WAF rule set.
  required final pulumi.Input<List<String>> targetRuleIds,

  /// Target WAF rule set to apply the preconfigured WAF exclusion.
  required final pulumi.Input<String> targetRuleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestBodies':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
            >,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCookies':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
            >,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParams':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParams,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUris':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
            >,
            List<Map<String, dynamic>>
          >(
            requestUris,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri,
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
          GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody
              .fromMap,
        ),
      ),
      requestCookies: pulumi.decodeInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky
              .fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
              .fromMap,
        ),
      ),
      requestQueryParams: pulumi.decodeInput(
        map['requestQueryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
              .fromMap,
        ),
      ),
      requestUris: pulumi.decodeInput(
        map['requestUris'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri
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
