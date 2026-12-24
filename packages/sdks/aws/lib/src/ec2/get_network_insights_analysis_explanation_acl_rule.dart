// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_explanation_acl_rule_port_range.dart';

class const GetNetworkInsightsAnalysisExplanationAclRule({
  required final pulumi.Input<String> cidr,
  required final pulumi.Input<bool> egress,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationAclRulePortRange>
  >
  portRanges,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<String> ruleAction,
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'egress': egress,
      'portRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationAclRulePortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationAclRulePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': protocol,
      'ruleAction': ruleAction,
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      egress: pulumi.decodeInput(map['egress'], pulumi.decodeBool),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationAclRulePortRange.fromMap,
        ),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      ruleAction: pulumi.decodeInput(map['ruleAction'], pulumi.decodeString),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
