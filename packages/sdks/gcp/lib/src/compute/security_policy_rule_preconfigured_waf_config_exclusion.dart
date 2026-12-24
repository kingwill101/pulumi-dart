// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_request_body.dart';
import 'security_policy_rule_preconfigured_waf_config_exclusion_request_cooky.dart';
import 'security_policy_rule_preconfigured_waf_config_exclusion_request_header.dart';
import 'security_policy_rule_preconfigured_waf_config_exclusion_request_query_param.dart';
import 'security_policy_rule_preconfigured_waf_config_exclusion_request_uri.dart';

class const SecurityPolicyRulePreconfiguredWafConfigExclusion({
  /// A list of request body fields to be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody>?
  >?
  requestBodies,

  /// Request cookie whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky>?
  >?
  requestCookies,

  /// Request header whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader>?
  >?
  requestHeaders,

  /// Request query parameter whose value will be excluded from inspection during preconfigured WAF evaluation.
  /// Note that the parameter can be in the query string or in the POST body.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam>?
  >?
  requestQueryParams,

  /// Request URI from the request line to be excluded from inspection during preconfigured WAF evaluation.
  /// When specifying this field, the query or fragment part should be excluded.
  /// Structure is documented below.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri>?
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
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody>,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky>,
            List<Map<String, dynamic>>
          >(
            requestCookies,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParams,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri>,
            List<Map<String, dynamic>>
          >(
            requestUris,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionRequestBody.fromMap,
        ),
      ),
      requestCookies: pulumi.decodeOptionalInput(
        map['requestCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionRequestCooky.fromMap,
        ),
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionRequestHeader
              .fromMap,
        ),
      ),
      requestQueryParams: pulumi.decodeOptionalInput(
        map['requestQueryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam
              .fromMap,
        ),
      ),
      requestUris: pulumi.decodeOptionalInput(
        map['requestUris'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionRequestUri.fromMap,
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
