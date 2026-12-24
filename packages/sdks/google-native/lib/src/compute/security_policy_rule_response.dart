// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_http_header_action_response.dart';
import 'security_policy_rule_matcher_response.dart';
import 'security_policy_rule_network_matcher_response.dart';
import 'security_policy_rule_preconfigured_waf_config_response.dart';
import 'security_policy_rule_rate_limit_options_response.dart';
import 'security_policy_rule_redirect_options_response.dart';

/// Represents a rule that describes one or more match conditions along with the action to be taken when traffic matches this condition (allow or deny).
class const SecurityPolicyRuleResponse({
  /// The Action to perform when the rule is matched. The following are the valid actions: - allow: allow access to target. - deny(STATUS): deny access to target, returns the HTTP response code specified. Valid values for `STATUS` are 403, 404, and 502. - rate_based_ban: limit client traffic to the configured threshold and ban the client if the traffic exceeds the threshold. Configure parameters for this action in RateLimitOptions. Requires rate_limit_options to be set. - redirect: redirect to a different target. This can either be an internal reCAPTCHA redirect, or an external URL-based redirect via a 302 response. Parameters for this action can be configured via redirectOptions. This action is only supported in Global Security Policies of type CLOUD_ARMOR. - throttle: limit client traffic to the configured threshold. Configure parameters for this action in rateLimitOptions. Requires rate_limit_options to be set for this.
  required final pulumi.Input<String> action,

  /// An optional description of this resource. Provide this property when you create the resource.
  required final pulumi.Input<String> description,

  /// The direction in which this rule applies. This field may only be specified when versioned_expr is set to FIREWALL.
  required final pulumi.Input<String> direction,

  /// Denotes whether to enable logging for a particular rule. If logging is enabled, logs will be exported to the configured export destination in Stackdriver. Logs may be exported to BigQuery or Pub/Sub. Note: you cannot enable logging on "goto_next" rules. This field may only be specified when the versioned_expr is set to FIREWALL.
  required final pulumi.Input<bool> enableLogging,

  /// Optional, additional actions that are performed on headers. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  required final pulumi.Input<SecurityPolicyRuleHttpHeaderActionResponse>
  headerAction,

  /// [Output only] Type of the resource. Always compute#securityPolicyRule for security policy rules
  required final pulumi.Input<String> kind,

  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding 'action' is enforced.
  required final pulumi.Input<SecurityPolicyRuleMatcherResponse> match,

  /// A match condition that incoming packets are evaluated against for CLOUD_ARMOR_NETWORK security policies. If it matches, the corresponding 'action' is enforced. The match criteria for a rule consists of built-in match fields (like 'srcIpRanges') and potentially multiple user-defined match fields ('userDefinedFields'). Field values may be extracted directly from the packet or derived from it (e.g. 'srcRegionCodes'). Some fields may not be present in every packet (e.g. 'srcPorts'). A user-defined field is only present if the base header is found in the packet and the entire field is in bounds. Each match field may specify which values can match it, listing one or more ranges, prefixes, or exact values that are considered a match for the field. A field value must be present in order to match a specified match field. If no match values are specified for a match field, then any field value is considered to match it, and it's not required to be present. For strings specifying '*' is also equivalent to match all. For a packet to match a rule, all specified match fields must match the corresponding field values derived from the packet. Example: networkMatch: srcIpRanges: - "192.0.2.0/24" - "198.51.100.0/24" userDefinedFields: - name: "ipv4_fragment_offset" values: - "1-0x1fff" The above match condition matches packets with a source IP in 192.0.2.0/24 or 198.51.100.0/24 and a user-defined field named "ipv4_fragment_offset" with a value between 1 and 0x1fff inclusive.
  required final pulumi.Input<SecurityPolicyRuleNetworkMatcherResponse>
  networkMatch,

  /// Preconfigured WAF configuration to be applied for the rule. If the rule does not evaluate preconfigured WAF rules, i.e., if evaluatePreconfiguredWaf() is not used, this field will have no effect.
  required final pulumi.Input<SecurityPolicyRulePreconfiguredWafConfigResponse>
  preconfiguredWafConfig,

  /// If set to true, the specified action is not enforced.
  required final pulumi.Input<bool> preview,

  /// An integer indicating the priority of a rule in the list. The priority must be a positive value between 0 and 2147483647. Rules are evaluated from highest to lowest priority where 0 is the highest priority and 2147483647 is the lowest priority.
  required final pulumi.Input<int> priority,

  /// Must be specified if the action is "rate_based_ban" or "throttle". Cannot be specified for any other actions.
  required final pulumi.Input<SecurityPolicyRuleRateLimitOptionsResponse>
  rateLimitOptions,

  /// Parameters defining the redirect action. Cannot be specified for any other actions. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  required final pulumi.Input<SecurityPolicyRuleRedirectOptionsResponse>
  redirectOptions,

  /// This must be specified for redirect actions. Cannot be specified for any other actions.
  required final pulumi.Input<String> redirectTarget,

  /// The minimum managed protection tier required for this rule. [Deprecated] Use requiredManagedProtectionTiers instead.
  required final pulumi.Input<String> ruleManagedProtectionTier,

  /// Identifier for the rule. This is only unique within the given security policy. This can only be set during rule creation, if rule number is not specified it will be generated by the server.
  required final pulumi.Input<String> ruleNumber,

  /// Calculation of the complexity of a single firewall security policy rule.
  required final pulumi.Input<int> ruleTupleCount,

  /// A list of network resource URLs to which this rule applies. This field allows you to control which network's VMs get this rule. If this field is left blank, all VMs within the organization will receive the rule. This field may only be specified when versioned_expr is set to FIREWALL.
  required final pulumi.Input<List<String>> targetResources,

  /// A list of service accounts indicating the sets of instances that are applied with this rule.
  required final pulumi.Input<List<String>> targetServiceAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'direction': direction,
      'enableLogging': enableLogging,
      'headerAction':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleHttpHeaderActionResponse,
            Map<String, dynamic>
          >(headerAction, (value) => value.toMap()),
      'kind': kind,
      'match':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleMatcherResponse,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'networkMatch':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleNetworkMatcherResponse,
            Map<String, dynamic>
          >(networkMatch, (value) => value.toMap()),
      'preconfiguredWafConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyRulePreconfiguredWafConfigResponse,
            Map<String, dynamic>
          >(preconfiguredWafConfig, (value) => value.toMap()),
      'preview': preview,
      'priority': priority,
      'rateLimitOptions':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleRateLimitOptionsResponse,
            Map<String, dynamic>
          >(rateLimitOptions, (value) => value.toMap()),
      'redirectOptions':
          pulumi.Input.mapInputValue<
            SecurityPolicyRuleRedirectOptionsResponse,
            Map<String, dynamic>
          >(redirectOptions, (value) => value.toMap()),
      'redirectTarget': redirectTarget,
      'ruleManagedProtectionTier': ruleManagedProtectionTier,
      'ruleNumber': ruleNumber,
      'ruleTupleCount': ruleTupleCount,
      'targetResources': targetResources,
      'targetServiceAccounts': targetServiceAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      enableLogging: pulumi.decodeInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      headerAction: pulumi.decodeObjectInput(
        map['headerAction'],
        SecurityPolicyRuleHttpHeaderActionResponse.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      match: pulumi.decodeObjectInput(
        map['match'],
        SecurityPolicyRuleMatcherResponse.fromMap,
      ),
      networkMatch: pulumi.decodeObjectInput(
        map['networkMatch'],
        SecurityPolicyRuleNetworkMatcherResponse.fromMap,
      ),
      preconfiguredWafConfig: pulumi.decodeObjectInput(
        map['preconfiguredWafConfig'],
        SecurityPolicyRulePreconfiguredWafConfigResponse.fromMap,
      ),
      preview: pulumi.decodeInput(map['preview'], pulumi.decodeBool),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rateLimitOptions: pulumi.decodeObjectInput(
        map['rateLimitOptions'],
        SecurityPolicyRuleRateLimitOptionsResponse.fromMap,
      ),
      redirectOptions: pulumi.decodeObjectInput(
        map['redirectOptions'],
        SecurityPolicyRuleRedirectOptionsResponse.fromMap,
      ),
      redirectTarget: pulumi.decodeInput(
        map['redirectTarget'],
        pulumi.decodeString,
      ),
      ruleManagedProtectionTier: pulumi.decodeInput(
        map['ruleManagedProtectionTier'],
        pulumi.decodeString,
      ),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeString),
      ruleTupleCount: pulumi.decodeInput(
        map['ruleTupleCount'],
        pulumi.decodeInt,
      ),
      targetResources: pulumi.decodeInput(
        map['targetResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetServiceAccounts: pulumi.decodeInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
