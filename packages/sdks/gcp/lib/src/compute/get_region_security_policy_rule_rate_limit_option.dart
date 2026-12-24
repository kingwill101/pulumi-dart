// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_security_policy_rule_rate_limit_option_ban_threshold.dart';
import 'get_region_security_policy_rule_rate_limit_option_enforce_on_key_config.dart';
import 'get_region_security_policy_rule_rate_limit_option_rate_limit_threshold.dart';

class const GetRegionSecurityPolicyRuleRateLimitOption({
  /// Can only be specified if the action for the rule is "rateBasedBan".
  /// If specified, determines the time (in seconds) the traffic will continue to be banned by the rate limit after the rate falls below the threshold.
  required final pulumi.Input<int> banDurationSec,

  /// Can only be specified if the action for the rule is "rateBasedBan".
  /// If specified, the key will be banned for the configured 'banDurationSec' when the number of requests that exceed the 'rateLimitThreshold' also exceed this 'banThreshold'.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRuleRateLimitOptionBanThreshold>
  >
  banThresholds,

  /// Action to take for requests that are under the configured rate limit threshold.
  /// Valid option is "allow" only.
  required final pulumi.Input<String> conformAction,

  /// Determines the key to enforce the rateLimitThreshold on. Possible values are:
  /// * ALL: A single rate limit threshold is applied to all the requests matching this rule. This is the default value if "enforceOnKey" is not configured.
  /// * IP: The source IP address of the request is the key. Each IP has this limit enforced separately.
  /// * HTTP_HEADER: The value of the HTTP header whose name is configured under "enforceOnKeyName". The key value is truncated to the first 128 bytes of the header value. If no such header is present in the request, the key type defaults to ALL.
  /// * XFF_IP: The first IP address (i.e. the originating client IP address) specified in the list of IPs under X-Forwarded-For HTTP header. If no such header is present or the value is not a valid IP, the key defaults to the source IP address of the request i.e. key type IP.
  /// * HTTP_COOKIE: The value of the HTTP cookie whose name is configured under "enforceOnKeyName". The key value is truncated to the first 128 bytes of the cookie value. If no such cookie is present in the request, the key type defaults to ALL.
  /// * HTTP_PATH: The URL path of the HTTP request. The key value is truncated to the first 128 bytes.
  /// * SNI: Server name indication in the TLS session of the HTTPS request. The key value is truncated to the first 128 bytes. The key type defaults to ALL on a HTTP session.
  /// * REGION_CODE: The country/region from which the request originates.
  /// * TLS_JA3_FINGERPRINT: JA3 TLS/SSL fingerprint if the client connects using HTTPS, HTTP/2 or HTTP/3. If not available, the key type defaults to ALL.
  /// * TLS_JA4_FINGERPRINT: JA4 TLS/SSL fingerprint if the client connects using HTTPS, HTTP/2 or HTTP/3. If not available, the key type defaults to ALL.
  /// * USER_IP: The IP address of the originating client, which is resolved based on "userIpRequestHeaders" configured with the security policy. If there is no "userIpRequestHeaders" configuration or an IP address cannot be resolved from it, the key type defaults to IP.
  /// * ASN: The autonomous system number of the originating client. If not available, the key type defaults to ALL. Possible values: ["ALL", "IP", "HTTP_HEADER", "XFF_IP", "HTTP_COOKIE", "HTTP_PATH", "SNI", "REGION_CODE", "TLS_JA3_FINGERPRINT", "TLS_JA4_FINGERPRINT", "USER_IP", "ASN"]
  required final pulumi.Input<String> enforceOnKey,

  /// If specified, any combination of values of enforceOnKeyType/enforceOnKeyName is treated as the key on which ratelimit threshold/action is enforced.
  /// You can specify up to 3 enforceOnKeyConfigs.
  /// If enforceOnKeyConfigs is specified, enforceOnKey must not be specified.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig>
  >
  enforceOnKeyConfigs,

  /// Rate limit key name applicable only for the following key types:
  /// HTTP_HEADER -- Name of the HTTP header whose value is taken as the key value.
  /// HTTP_COOKIE -- Name of the HTTP cookie whose value is taken as the key value.
  required final pulumi.Input<String> enforceOnKeyName,

  /// Action to take for requests that are above the configured rate limit threshold, to deny with a specified HTTP response code.
  /// Valid options are deny(STATUS), where valid values for STATUS are 403, 404, 429, and 502.
  required final pulumi.Input<String> exceedAction,

  /// Threshold at which to begin ratelimiting.
  required final pulumi.Input<
    List<GetRegionSecurityPolicyRuleRateLimitOptionRateLimitThreshold>
  >
  rateLimitThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'banDurationSec': banDurationSec,
      'banThresholds':
          pulumi.Input.mapInputValue<
            List<GetRegionSecurityPolicyRuleRateLimitOptionBanThreshold>,
            List<Map<String, dynamic>>
          >(
            banThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRuleRateLimitOptionBanThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conformAction': conformAction,
      'enforceOnKey': enforceOnKey,
      'enforceOnKeyConfigs':
          pulumi.Input.mapInputValue<
            List<GetRegionSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig>,
            List<Map<String, dynamic>>
          >(
            enforceOnKeyConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enforceOnKeyName': enforceOnKeyName,
      'exceedAction': exceedAction,
      'rateLimitThresholds':
          pulumi.Input.mapInputValue<
            List<GetRegionSecurityPolicyRuleRateLimitOptionRateLimitThreshold>,
            List<Map<String, dynamic>>
          >(
            rateLimitThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionSecurityPolicyRuleRateLimitOptionRateLimitThreshold,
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
          GetRegionSecurityPolicyRuleRateLimitOptionBanThreshold.fromMap,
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
          GetRegionSecurityPolicyRuleRateLimitOptionEnforceOnKeyConfig.fromMap,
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
      rateLimitThresholds: pulumi.decodeInput(
        map['rateLimitThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyRuleRateLimitOptionRateLimitThreshold.fromMap,
        ),
      ),
    );
  }
}
