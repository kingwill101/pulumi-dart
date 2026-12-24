// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_waf_configuration_disabled_rule_group.dart';
import 'get_application_gateway_waf_configuration_exclusion.dart';

class const GetApplicationGatewayWafConfiguration({
  /// One or more `disabledRuleGroup` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayWafConfigurationDisabledRuleGroup>
  >
  disabledRuleGroups,

  /// Is the Web Application Firewall enabled?
  required final pulumi.Input<bool> enabled,

  /// One or more `exclusion` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayWafConfigurationExclusion>
  >
  exclusions,

  /// The File Upload Limit in MB.
  required final pulumi.Input<int> fileUploadLimitMb,

  /// The Web Application Firewall Mode.
  required final pulumi.Input<String> firewallMode,

  /// The Maximum Request Body Size in KB.
  required final pulumi.Input<int> maxRequestBodySizeKb,

  /// Is Request Body Inspection enabled?
  required final pulumi.Input<bool> requestBodyCheck,

  /// The Type of the Rule Set used for this Web Application Firewall.
  required final pulumi.Input<String> ruleSetType,

  /// The Version of the Rule Set used for this Web Application Firewall.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledRuleGroups':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayWafConfigurationDisabledRuleGroup>,
            List<Map<String, dynamic>>
          >(
            disabledRuleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayWafConfigurationDisabledRuleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'exclusions':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayWafConfigurationExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayWafConfigurationExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileUploadLimitMb': fileUploadLimitMb,
      'firewallMode': firewallMode,
      'maxRequestBodySizeKb': maxRequestBodySizeKb,
      'requestBodyCheck': requestBodyCheck,
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledRuleGroups: pulumi.decodeInput(
        map['disabledRuleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayWafConfigurationDisabledRuleGroup.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayWafConfigurationExclusion.fromMap,
        ),
      ),
      fileUploadLimitMb: pulumi.decodeInput(
        map['fileUploadLimitMb'],
        pulumi.decodeInt,
      ),
      firewallMode: pulumi.decodeInput(
        map['firewallMode'],
        pulumi.decodeString,
      ),
      maxRequestBodySizeKb: pulumi.decodeInput(
        map['maxRequestBodySizeKb'],
        pulumi.decodeInt,
      ),
      requestBodyCheck: pulumi.decodeInput(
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
