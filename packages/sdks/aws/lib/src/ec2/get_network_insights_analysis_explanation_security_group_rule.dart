// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_explanation_security_group_rule_port_range.dart';

class const GetNetworkInsightsAnalysisExplanationSecurityGroupRule({
  required final pulumi.Input<String> cidr,
  required final pulumi.Input<String> direction,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSecurityGroupRulePortRange>
  >
  portRanges,
  required final pulumi.Input<String> prefixListId,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<String> securityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'direction': direction,
      'portRanges':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisExplanationSecurityGroupRulePortRange
            >,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSecurityGroupRulePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixListId': prefixListId,
      'protocol': protocol,
      'securityGroupId': securityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSecurityGroupRulePortRange
              .fromMap,
        ),
      ),
      prefixListId: pulumi.decodeInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
