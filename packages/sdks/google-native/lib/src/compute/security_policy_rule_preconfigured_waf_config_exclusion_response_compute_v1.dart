// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_field_params_response_compute_v1.dart';

class const SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeV1({
  /// A list of request cookie names whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<
      SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
    >
  >
  requestCookiesToExclude,

  /// A list of request header names whose value will be excluded from inspection during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<
      SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
    >
  >
  requestHeadersToExclude,

  /// A list of request query parameter names whose value will be excluded from inspection during preconfigured WAF evaluation. Note that the parameter can be in the query string or in the POST body.
  required final pulumi.Input<
    List<
      SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
    >
  >
  requestQueryParamsToExclude,

  /// A list of request URIs from the request line to be excluded from inspection during preconfigured WAF evaluation. When specifying this field, the query or fragment part should be excluded.
  required final pulumi.Input<
    List<
      SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
    >
  >
  requestUrisToExclude,

  /// A list of target rule IDs under the WAF rule set to apply the preconfigured WAF exclusion. If omitted, it refers to all the rule IDs under the WAF rule set.
  required final pulumi.Input<List<String>> targetRuleIds,

  /// Target WAF rule set to apply the preconfigured WAF exclusion.
  required final pulumi.Input<String> targetRuleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestCookiesToExclude':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            requestCookiesToExclude,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeadersToExclude':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            requestHeadersToExclude,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestQueryParamsToExclude':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            requestQueryParamsToExclude,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestUrisToExclude':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            requestUrisToExclude,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRuleIds': targetRuleIds,
      'targetRuleSet': targetRuleSet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestCookiesToExclude: pulumi.decodeInput(
        map['requestCookiesToExclude'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
              .fromMap,
        ),
      ),
      requestHeadersToExclude: pulumi.decodeInput(
        map['requestHeadersToExclude'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
              .fromMap,
        ),
      ),
      requestQueryParamsToExclude: pulumi.decodeInput(
        map['requestQueryParamsToExclude'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
              .fromMap,
        ),
      ),
      requestUrisToExclude: pulumi.decodeInput(
        map['requestUrisToExclude'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsResponseComputeV1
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
