// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_explanation_security_group_rule_port_range.dart';

class const NetworkInsightsAnalysisExplanationSecurityGroupRule({
  final pulumi.Input<String?>? cidr,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationSecurityGroupRulePortRange>?
  >?
  portRanges,
  final pulumi.Input<String?>? prefixListId,
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<String?>? securityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'direction': ?direction,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSecurityGroupRulePortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSecurityGroupRulePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixListId': ?prefixListId,
      'protocol': ?protocol,
      'securityGroupId': ?securityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSecurityGroupRulePortRange.fromMap,
        ),
      ),
      prefixListId: pulumi.decodeOptionalInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
