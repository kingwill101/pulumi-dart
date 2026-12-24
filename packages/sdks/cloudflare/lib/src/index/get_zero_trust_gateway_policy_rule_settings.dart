// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_policy_rule_settings_biso_admin_controls.dart';
import 'get_zero_trust_gateway_policy_rule_settings_block_page.dart';
import 'get_zero_trust_gateway_policy_rule_settings_check_session.dart';
import 'get_zero_trust_gateway_policy_rule_settings_dns_resolvers.dart';
import 'get_zero_trust_gateway_policy_rule_settings_egress.dart';
import 'get_zero_trust_gateway_policy_rule_settings_forensic_copy.dart';
import 'get_zero_trust_gateway_policy_rule_settings_forward.dart';
import 'get_zero_trust_gateway_policy_rule_settings_l4override.dart';
import 'get_zero_trust_gateway_policy_rule_settings_notification_settings.dart';
import 'get_zero_trust_gateway_policy_rule_settings_payload_log.dart';
import 'get_zero_trust_gateway_policy_rule_settings_quarantine.dart';
import 'get_zero_trust_gateway_policy_rule_settings_redirect.dart';
import 'get_zero_trust_gateway_policy_rule_settings_resolve_dns_internally.dart';
import 'get_zero_trust_gateway_policy_rule_settings_untrusted_cert.dart';

class const GetZeroTrustGatewayPolicyRuleSettings({
  /// Add custom headers to allowed requests as key-value pairs. Use header names as keys that map to arrays of header values. Header values may contain `@{selector.name}` variable references that are interpolated at the edge. Use `@@{` to escape a literal `@{`. A maximum of 20 header operations (add + set + delete) is allowed per policy. Each header name may not exceed 256 bytes and each header value may not exceed 4 KB. Settable only for `http` rules with the action set to `allow`.
  required final pulumi.Input<Map<String, List<String>>> addHeaders,

  /// Set to enable MSP children to bypass this rule. Only parent MSP accounts can set this. this rule. Settable for all types of rules.
  required final pulumi.Input<bool> allowChildBypass,

  /// Configure browser isolation behavior. Settable only for `http` rules with the action set to `isolate`.
  required final pulumi.Input<
    GetZeroTrustGatewayPolicyRuleSettingsBisoAdminControls
  >
  bisoAdminControls,

  /// Configure custom block page settings. If missing or null, use the account settings. Settable only for `http` rules with the action set to `block`.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsBlockPage>
  blockPage,

  /// Enable the custom block page. Settable only for `dns` rules with action `block`.
  required final pulumi.Input<bool> blockPageEnabled,

  /// Explain why the rule blocks the request. The custom block page shows this text (if enabled). Settable only for `dns`, `l4`, and `http` rules when the action set to `block`.
  required final pulumi.Input<String> blockReason,

  /// Set to enable MSP accounts to bypass their parent's rules. Only MSP child accounts can set this. Settable for all types of rules.
  required final pulumi.Input<bool> bypassParentRule,

  /// Configure session check behavior. Settable only for `l4` and `http` rules with the action set to `allow`.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsCheckSession>
  checkSession,

  /// Remove headers from allowed requests by name. A maximum of 20 header operations (add + set + delete) is allowed per policy. Each header name may not exceed 256 bytes. Settable only for `http` rules with the action set to `allow`.
  required final pulumi.Input<List<String>> deleteHeaders,

  /// Configure custom resolvers to route queries that match the resolver policy. Unused with 'resolve*dns*through*cloudflare' or 'resolve*dns*internally' settings. DNS queries get routed to the address closest to their origin. Only valid when a rule's action set to 'resolve'. Settable only for `dnsResolver` rules.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsDnsResolvers>
  dnsResolvers,

  /// Configure how Gateway Proxy traffic egresses. You can enable this setting for rules with Egress actions and filters, or omit it to indicate local egress via WARP IPs. Settable only for `egress` rules.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsEgress>
  egress,

  /// Configure whether a copy of the HTTP request will be sent to storage when the rule matches.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsForensicCopy>
  forensicCopy,

  /// Forward matching HTTP requests to a Worker. Required for `http` rules with the action set to `forward`.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsForward>
  forward,

  /// Ignore category matches at CNAME domains in a response. When off, evaluate categories in this rule against all CNAME domain categories in the response. Settable only for `dns` and `dnsResolver` rules.
  required final pulumi.Input<bool> ignoreCnameCategoryMatches,

  /// Specify whether to disable DNSSEC validation (for Allow actions) [INSECURE]. Settable only for `dns` rules.
  required final pulumi.Input<bool> insecureDisableDnssecValidation,

  /// Enable IPs in DNS resolver category blocks. The system blocks only domain name categories unless you enable this setting. Settable only for `dns` and `dnsResolver` rules.
  required final pulumi.Input<bool> ipCategories,

  /// Indicates whether to include IPs in DNS resolver indicator feed blocks. Default, indicator feeds block only domain names. Settable only for `dns` and `dnsResolver` rules.
  required final pulumi.Input<bool> ipIndicatorFeeds,

  /// Send matching traffic to the supplied destination IP address and port. Settable only for `l4` rules with the action set to `l4Override`.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsL4override>
  l4override,

  /// Configure a notification to display on the user's device when this rule matched. Settable for all types of rules with the action set to `block`.
  required final pulumi.Input<
    GetZeroTrustGatewayPolicyRuleSettingsNotificationSettings
  >
  notificationSettings,

  /// Defines a hostname for override, for the matching DNS queries. Settable only for `dns` rules with the action set to `override`.
  required final pulumi.Input<String> overrideHost,

  /// Defines a an IP or set of IPs for overriding matched DNS queries. Settable only for `dns` rules with the action set to `override`.
  required final pulumi.Input<List<String>> overrideIps,

  /// Configure DLP payload logging. Settable only for `http` rules.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsPayloadLog>
  payloadLog,

  /// Configure settings that apply to quarantine rules. Settable only for `http` rules.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsQuarantine>
  quarantine,

  /// Apply settings to redirect rules. Settable only for `http` rules with the action set to `redirect`.
  required final pulumi.Input<GetZeroTrustGatewayPolicyRuleSettingsRedirect>
  redirect,

  /// Configure to forward the query to the internal DNS service, passing the specified 'view*id' as input. Not used when 'dns*resolvers' is specified or 'resolve*dns*through*cloudflare' is set. Only valid when a rule's action set to 'resolve'. Settable only for `dnsResolver` rules.
  required final pulumi.Input<
    GetZeroTrustGatewayPolicyRuleSettingsResolveDnsInternally
  >
  resolveDnsInternally,

  /// Enable to send queries that match the policy to Cloudflare's default 1.1.1.1 DNS resolver. Cannot set when 'dns*resolvers' specified or 'resolve*dns_internally' is set. Only valid when a rule's action set to 'resolve'. Settable only for `dnsResolver` rules.
  required final pulumi.Input<bool> resolveDnsThroughCloudflare,

  /// Replace existing headers on allowed requests with the specified key-value pairs. If a header does not exist, it is added. Header values may contain `@{selector.name}` variable references that are interpolated at the edge. Use `@@{` to escape a literal `@{`. A maximum of 20 header operations (add + set + delete) is allowed per policy. Each header name may not exceed 256 bytes and each header value may not exceed 4 KB. Settable only for `http` rules with the action set to `allow`.
  required final pulumi.Input<Map<String, List<String>>> setHeaders,

  /// Configure behavior when an upstream certificate is invalid or an SSL error occurs. Settable only for `http` rules with the action set to `allow`.
  required final pulumi.Input<
    GetZeroTrustGatewayPolicyRuleSettingsUntrustedCert
  >
  untrustedCert,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addHeaders': addHeaders,
      'allowChildBypass': allowChildBypass,
      'bisoAdminControls':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsBisoAdminControls,
            Map<String, dynamic>
          >(bisoAdminControls, (value) => value.toMap()),
      'blockPage':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsBlockPage,
            Map<String, dynamic>
          >(blockPage, (value) => value.toMap()),
      'blockPageEnabled': blockPageEnabled,
      'blockReason': blockReason,
      'bypassParentRule': bypassParentRule,
      'checkSession':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsCheckSession,
            Map<String, dynamic>
          >(checkSession, (value) => value.toMap()),
      'deleteHeaders': deleteHeaders,
      'dnsResolvers':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsDnsResolvers,
            Map<String, dynamic>
          >(dnsResolvers, (value) => value.toMap()),
      'egress':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsEgress,
            Map<String, dynamic>
          >(egress, (value) => value.toMap()),
      'forensicCopy':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsForensicCopy,
            Map<String, dynamic>
          >(forensicCopy, (value) => value.toMap()),
      'forward':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsForward,
            Map<String, dynamic>
          >(forward, (value) => value.toMap()),
      'ignoreCnameCategoryMatches': ignoreCnameCategoryMatches,
      'insecureDisableDnssecValidation': insecureDisableDnssecValidation,
      'ipCategories': ipCategories,
      'ipIndicatorFeeds': ipIndicatorFeeds,
      'l4override':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsL4override,
            Map<String, dynamic>
          >(l4override, (value) => value.toMap()),
      'notificationSettings':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'overrideHost': overrideHost,
      'overrideIps': overrideIps,
      'payloadLog':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsPayloadLog,
            Map<String, dynamic>
          >(payloadLog, (value) => value.toMap()),
      'quarantine':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsQuarantine,
            Map<String, dynamic>
          >(quarantine, (value) => value.toMap()),
      'redirect':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
      'resolveDnsInternally':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsResolveDnsInternally,
            Map<String, dynamic>
          >(resolveDnsInternally, (value) => value.toMap()),
      'resolveDnsThroughCloudflare': resolveDnsThroughCloudflare,
      'setHeaders': setHeaders,
      'untrustedCert':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPolicyRuleSettingsUntrustedCert,
            Map<String, dynamic>
          >(untrustedCert, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addHeaders: pulumi.decodeInput(
        map['addHeaders'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      allowChildBypass: pulumi.decodeInput(
        map['allowChildBypass'],
        pulumi.decodeBool,
      ),
      bisoAdminControls: pulumi.decodeObjectInput(
        map['bisoAdminControls'],
        GetZeroTrustGatewayPolicyRuleSettingsBisoAdminControls.fromMap,
      ),
      blockPage: pulumi.decodeObjectInput(
        map['blockPage'],
        GetZeroTrustGatewayPolicyRuleSettingsBlockPage.fromMap,
      ),
      blockPageEnabled: pulumi.decodeInput(
        map['blockPageEnabled'],
        pulumi.decodeBool,
      ),
      blockReason: pulumi.decodeInput(map['blockReason'], pulumi.decodeString),
      bypassParentRule: pulumi.decodeInput(
        map['bypassParentRule'],
        pulumi.decodeBool,
      ),
      checkSession: pulumi.decodeObjectInput(
        map['checkSession'],
        GetZeroTrustGatewayPolicyRuleSettingsCheckSession.fromMap,
      ),
      deleteHeaders: pulumi.decodeInput(
        map['deleteHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsResolvers: pulumi.decodeObjectInput(
        map['dnsResolvers'],
        GetZeroTrustGatewayPolicyRuleSettingsDnsResolvers.fromMap,
      ),
      egress: pulumi.decodeObjectInput(
        map['egress'],
        GetZeroTrustGatewayPolicyRuleSettingsEgress.fromMap,
      ),
      forensicCopy: pulumi.decodeObjectInput(
        map['forensicCopy'],
        GetZeroTrustGatewayPolicyRuleSettingsForensicCopy.fromMap,
      ),
      forward: pulumi.decodeObjectInput(
        map['forward'],
        GetZeroTrustGatewayPolicyRuleSettingsForward.fromMap,
      ),
      ignoreCnameCategoryMatches: pulumi.decodeInput(
        map['ignoreCnameCategoryMatches'],
        pulumi.decodeBool,
      ),
      insecureDisableDnssecValidation: pulumi.decodeInput(
        map['insecureDisableDnssecValidation'],
        pulumi.decodeBool,
      ),
      ipCategories: pulumi.decodeInput(map['ipCategories'], pulumi.decodeBool),
      ipIndicatorFeeds: pulumi.decodeInput(
        map['ipIndicatorFeeds'],
        pulumi.decodeBool,
      ),
      l4override: pulumi.decodeObjectInput(
        map['l4override'],
        GetZeroTrustGatewayPolicyRuleSettingsL4override.fromMap,
      ),
      notificationSettings: pulumi.decodeObjectInput(
        map['notificationSettings'],
        GetZeroTrustGatewayPolicyRuleSettingsNotificationSettings.fromMap,
      ),
      overrideHost: pulumi.decodeInput(
        map['overrideHost'],
        pulumi.decodeString,
      ),
      overrideIps: pulumi.decodeInput(
        map['overrideIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      payloadLog: pulumi.decodeObjectInput(
        map['payloadLog'],
        GetZeroTrustGatewayPolicyRuleSettingsPayloadLog.fromMap,
      ),
      quarantine: pulumi.decodeObjectInput(
        map['quarantine'],
        GetZeroTrustGatewayPolicyRuleSettingsQuarantine.fromMap,
      ),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        GetZeroTrustGatewayPolicyRuleSettingsRedirect.fromMap,
      ),
      resolveDnsInternally: pulumi.decodeObjectInput(
        map['resolveDnsInternally'],
        GetZeroTrustGatewayPolicyRuleSettingsResolveDnsInternally.fromMap,
      ),
      resolveDnsThroughCloudflare: pulumi.decodeInput(
        map['resolveDnsThroughCloudflare'],
        pulumi.decodeBool,
      ),
      setHeaders: pulumi.decodeInput(
        map['setHeaders'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      untrustedCert: pulumi.decodeObjectInput(
        map['untrustedCert'],
        GetZeroTrustGatewayPolicyRuleSettingsUntrustedCert.fromMap,
      ),
    );
  }
}
