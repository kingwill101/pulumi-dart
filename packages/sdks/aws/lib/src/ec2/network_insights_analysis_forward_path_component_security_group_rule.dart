// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_forward_path_component_security_group_rule_port_range.dart';

class const NetworkInsightsAnalysisForwardPathComponentSecurityGroupRule({
  final pulumi.Input<String?>? cidr,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentSecurityGroupRulePortRange>?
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
            List<
              NetworkInsightsAnalysisForwardPathComponentSecurityGroupRulePortRange
            >,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentSecurityGroupRulePortRange,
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
          NetworkInsightsAnalysisForwardPathComponentSecurityGroupRulePortRange
              .fromMap,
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
