// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_firewall_disabled_rule_group.dart';
import 'application_gateway_firewall_exclusion.dart';

/// Application gateway web application firewall configuration.
class const ApplicationGatewayWebApplicationFirewallConfiguration({
  /// The disabled rule groups.
  final pulumi.Input<List<ApplicationGatewayFirewallDisabledRuleGroup>?>?
  disabledRuleGroups,

  /// Whether the web application firewall is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// The exclusion list.
  final pulumi.Input<List<ApplicationGatewayFirewallExclusion>?>? exclusions,

  /// Maximum file upload size in Mb for WAF.
  final pulumi.Input<int?>? fileUploadLimitInMb,

  /// Web application firewall mode.
  required final pulumi.Input<dynamic> firewallMode,

  /// Maximum request body size for WAF.
  final pulumi.Input<int?>? maxRequestBodySize,

  /// Maximum request body size in Kb for WAF.
  final pulumi.Input<int?>? maxRequestBodySizeInKb,

  /// Whether allow WAF to check request Body.
  final pulumi.Input<bool?>? requestBodyCheck,

  /// The type of the web application firewall rule set. Possible values are: 'OWASP'.
  required final pulumi.Input<String> ruleSetType,

  /// The version of the rule set type.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledRuleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFirewallDisabledRuleGroup>,
            List<Map<String, dynamic>>
          >(
            disabledRuleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFirewallDisabledRuleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFirewallExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFirewallExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileUploadLimitInMb': ?fileUploadLimitInMb,
      'firewallMode': firewallMode,
      'maxRequestBodySize': ?maxRequestBodySize,
      'maxRequestBodySizeInKb': ?maxRequestBodySizeInKb,
      'requestBodyCheck': ?requestBodyCheck,
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledRuleGroups: pulumi.decodeOptionalInput(
        map['disabledRuleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFirewallDisabledRuleGroup.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFirewallExclusion.fromMap,
        ),
      ),
      fileUploadLimitInMb: pulumi.decodeOptionalInput(
        map['fileUploadLimitInMb'],
        pulumi.decodeInt,
      ),
      firewallMode: pulumi.decodeInput(map['firewallMode'], (value) => value),
      maxRequestBodySize: pulumi.decodeOptionalInput(
        map['maxRequestBodySize'],
        pulumi.decodeInt,
      ),
      maxRequestBodySizeInKb: pulumi.decodeOptionalInput(
        map['maxRequestBodySizeInKb'],
        pulumi.decodeInt,
      ),
      requestBodyCheck: pulumi.decodeOptionalInput(
        map['requestBodyCheck'],
        pulumi.decodeBool,
      ),
      ruleSetType: pulumi.decodeInput(map['ruleSetType'], pulumi.decodeString),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
