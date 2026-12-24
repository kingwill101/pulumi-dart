// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_rate_limit_option_ban_threshold.dart';
import 'get_security_policy_rule_rate_limit_option_enforce_on_key_config.dart';
import 'get_security_policy_rule_rate_limit_option_exceed_redirect_option.dart';
import 'get_security_policy_rule_rate_limit_option_rate_limit_threshold.dart';

class const GetSecurityPolicyRuleRateLimitOption({
  /// Can only be specified if the action for the rule is "rateBasedBan". If specified, determines the time (in seconds) the traffic will continue to be banned by the rate limit after the rate falls below the threshold.
  required final pulumi.Input<int> banDurationSec,

  /// Can only be specified if the action for the rule is "rateBasedBan". If specified, the key will be banned for the configured 'banDurationSec' when the number of requests that exceed the 'rateLimitThreshold' also exceed this 'banThreshold'.
  required final pulumi.Input<
    List<GetSecurityPolicyRuleRateLimitOptionBanThreshold>
  >
  banThresholds,

  /// Action to take for requests that are under the configured rate limit threshold. Valid option is "allow" only.
  required final pulumi.Input<String> conformAction,

  /// Determines the key to enforce the rateLimitThreshold on
  required final pulumi.Input<String> enforceOnKey,

  /// Enforce On Key Config of this security policy
  required final pulumi.Input<
    List<GetSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig>
  >
  enforceOnKeyConfigs,

  /// Rate limit key name applicable only for the following key types: HTTP_HEADER -- Name of the HTTP header whose value is taken as the key value. HTTP_COOKIE -- Name of the HTTP cookie whose value is taken as the key value.
  required final pulumi.Input<String> enforceOnKeyName,

  /// Action to take for requests that are above the configured rate limit threshold, to either deny with a specified HTTP response code, or redirect to a different endpoint. Valid options are "deny()" where valid values for status are 403, 404, 429, and 502, and "redirect" where the redirect parameters come from exceedRedirectOptions below.
  required final pulumi.Input<String> exceedAction,

  /// Parameters defining the redirect action that is used as the exceed action. Cannot be specified if the exceed action is not redirect.
  required final pulumi.Input<
    List<GetSecurityPolicyRuleRateLimitOptionExceedRedirectOption>
  >
  exceedRedirectOptions,

  /// Threshold at which to begin ratelimiting.
  required final pulumi.Input<
    List<GetSecurityPolicyRuleRateLimitOptionRateLimitThreshold>
  >
  rateLimitThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'banDurationSec': banDurationSec,
      'banThresholds':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRateLimitOptionBanThreshold>,
            List<Map<String, dynamic>>
          >(
            banThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRateLimitOptionBanThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conformAction': conformAction,
      'enforceOnKey': enforceOnKey,
      'enforceOnKeyConfigs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig>,
            List<Map<String, dynamic>>
          >(
            enforceOnKeyConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enforceOnKeyName': enforceOnKeyName,
      'exceedAction': exceedAction,
      'exceedRedirectOptions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRateLimitOptionExceedRedirectOption>,
            List<Map<String, dynamic>>
          >(
            exceedRedirectOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRateLimitOptionExceedRedirectOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rateLimitThresholds':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRuleRateLimitOptionRateLimitThreshold>,
            List<Map<String, dynamic>>
          >(
            rateLimitThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRuleRateLimitOptionRateLimitThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      banDurationSec: pulumi.decodeInput(
        map['banDurationSec'],
        pulumi.decodeInt,
      ),
      banThresholds: pulumi.decodeInput(
        map['banThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRateLimitOptionBanThreshold.fromMap,
        ),
      ),
      conformAction: pulumi.decodeInput(
        map['conformAction'],
        pulumi.decodeString,
      ),
      enforceOnKey: pulumi.decodeInput(
        map['enforceOnKey'],
        pulumi.decodeString,
      ),
      enforceOnKeyConfigs: pulumi.decodeInput(
        map['enforceOnKeyConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig.fromMap,
        ),
      ),
      enforceOnKeyName: pulumi.decodeInput(
        map['enforceOnKeyName'],
        pulumi.decodeString,
      ),
      exceedAction: pulumi.decodeInput(
        map['exceedAction'],
        pulumi.decodeString,
      ),
      exceedRedirectOptions: pulumi.decodeInput(
        map['exceedRedirectOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRateLimitOptionExceedRedirectOption.fromMap,
        ),
      ),
      rateLimitThresholds: pulumi.decodeInput(
        map['rateLimitThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRuleRateLimitOptionRateLimitThreshold.fromMap,
        ),
      ),
    );
  }
}
