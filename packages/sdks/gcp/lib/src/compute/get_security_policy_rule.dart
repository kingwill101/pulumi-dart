// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_header_action.dart';
import 'get_security_policy_rule_match.dart';
import 'get_security_policy_rule_preconfigured_waf_config.dart';
import 'get_security_policy_rule_rate_limit_option.dart';
import 'get_security_policy_rule_redirect_option.dart';

class const GetSecurityPolicyRule({
  /// Action to take when match matches the request.
  required final pulumi.Input<String> action,

  /// An optional description of this rule. Max size is 64.
  required final pulumi.Input<String> description,

  /// Additional actions that are performed on headers.
  required final pulumi.Input<List<GetSecurityPolicyRuleHeaderAction>>
  headerActions,

  /// A match condition that incoming traffic is evaluated against. If it evaluates to true, the corresponding action is enforced.
  required final pulumi.Input<List<GetSecurityPolicyRuleMatch>> matches,

  /// Preconfigured WAF configuration to be applied for the rule. If the rule does not evaluate preconfigured WAF rules, i.e., if evaluatePreconfiguredWaf() is not used, this field will have no effect.
  required final pulumi.Input<List<GetSecurityPolicyRulePreconfiguredWafConfig>>
  preconfiguredWafConfigs,

  /// When set to true, the action specified above is not enforced. Stackdriver logs for requests that trigger a preview action are annotated as such.
  required final pulumi.Input<bool> preview,

  /// An unique positive integer indicating the priority of evaluation for a rule. Rules are evaluated from highest priority (lowest numerically) to lowest priority (highest numerically) in order.
  required final pulumi.Input<int> priority,

  /// Rate limit threshold for this security policy. Must be specified if the action is "rateBasedBan" or "throttle". Cannot be specified for any other actions.
  required final pulumi.Input<List<GetSecurityPolicyRuleRateLimitOption>>
  rateLimitOptions,

  /// Parameters defining the redirect action. Cannot be specified for any other actions.
  required final pulumi.Input<List<GetSecurityPolicyRuleRedirectOption>>
  redirectOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'headerActions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleHeaderAction>,
            List<Map<String, dynamic>>
          >(
            headerActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preconfiguredWafConfigs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRulePreconfiguredWafConfig>,
            List<Map<String, dynamic>>
          >(
            preconfiguredWafConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preview': preview,
      'priority': priority,
      'rateLimitOptions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRateLimitOption>,
            List<Map<String, dynamic>>
          >(
            rateLimitOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRateLimitOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'redirectOptions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRedirectOption>,
            List<Map<String, dynamic>>
          >(
            redirectOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRedirectOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      headerActions: pulumi.decodeInput(
        map['headerActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleHeaderAction.fromMap,
        ),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityPolicyRuleMatch.fromMap),
      ),
      preconfiguredWafConfigs: pulumi.decodeInput(
        map['preconfiguredWafConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfig.fromMap,
        ),
      ),
      preview: pulumi.decodeInput(map['preview'], pulumi.decodeBool),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      rateLimitOptions: pulumi.decodeInput(
        map['rateLimitOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRateLimitOption.fromMap,
        ),
      ),
      redirectOptions: pulumi.decodeInput(
        map['redirectOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRedirectOption.fromMap,
        ),
      ),
    );
  }
}
