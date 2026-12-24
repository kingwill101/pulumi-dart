// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_waf_configuration_disabled_rule_group.dart';
import 'application_gateway_waf_configuration_exclusion.dart';

class const ApplicationGatewayWafConfiguration({
  /// One or more `disabledRuleGroup` blocks as defined below.
  final pulumi.Input<
    List<ApplicationGatewayWafConfigurationDisabledRuleGroup>?
  >?
  disabledRuleGroups,

  /// Is the Web Application Firewall enabled?
  required final pulumi.Input<bool> enabled,

  /// One or more `exclusion` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayWafConfigurationExclusion>?>?
  exclusions,

  /// The File Upload Limit in MB. Accepted values are in the range `1`MB to `750`MB for the `WAF_v2` SKU, and `1`MB to `500`MB for all other SKUs. Defaults to `100`MB.
  final pulumi.Input<int?>? fileUploadLimitMb,

  /// The Web Application Firewall Mode. Possible values are `Detection` and `Prevention`.
  required final pulumi.Input<String> firewallMode,

  /// The Maximum Request Body Size in KB. Accepted values are in the range `1`KB to `128`KB. Defaults to `128`KB.
  final pulumi.Input<int?>? maxRequestBodySizeKb,

  /// Is Request Body Inspection enabled? Defaults to `true`.
  final pulumi.Input<bool?>? requestBodyCheck,

  /// The Type of the Rule Set used for this Web Application Firewall. Possible values are `OWASP`, `Microsoft_BotManagerRuleSet` and `Microsoft_DefaultRuleSet`. Defaults to `OWASP`.
  final pulumi.Input<String?>? ruleSetType,

  /// The Version of the Rule Set used for this Web Application Firewall. Possible values are `0.1`, `1.0`, `1.1`, `2.1`, `2.2`, `2.2.9`, `3.0`, `3.1` and `3.2`.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledRuleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayWafConfigurationDisabledRuleGroup>,
            List<Map<String, dynamic>>
          >(
            disabledRuleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayWafConfigurationDisabledRuleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayWafConfigurationExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayWafConfigurationExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileUploadLimitMb': ?fileUploadLimitMb,
      'firewallMode': firewallMode,
      'maxRequestBodySizeKb': ?maxRequestBodySizeKb,
      'requestBodyCheck': ?requestBodyCheck,
      'ruleSetType': ?ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledRuleGroups: pulumi.decodeOptionalInput(
        map['disabledRuleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayWafConfigurationDisabledRuleGroup.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayWafConfigurationExclusion.fromMap,
        ),
      ),
      fileUploadLimitMb: pulumi.decodeOptionalInput(
        map['fileUploadLimitMb'],
        pulumi.decodeInt,
      ),
      firewallMode: pulumi.decodeInput(
        map['firewallMode'],
        pulumi.decodeString,
      ),
      maxRequestBodySizeKb: pulumi.decodeOptionalInput(
        map['maxRequestBodySizeKb'],
        pulumi.decodeInt,
      ),
      requestBodyCheck: pulumi.decodeOptionalInput(
        map['requestBodyCheck'],
        pulumi.decodeBool,
      ),
      ruleSetType: pulumi.decodeOptionalInput(
        map['ruleSetType'],
        pulumi.decodeString,
      ),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
