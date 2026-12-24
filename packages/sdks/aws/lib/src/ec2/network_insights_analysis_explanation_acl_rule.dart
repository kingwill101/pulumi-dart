// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_explanation_acl_rule_port_range.dart';

class const NetworkInsightsAnalysisExplanationAclRule({
  final pulumi.Input<String?>? cidr,
  final pulumi.Input<bool?>? egress,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationAclRulePortRange>?>?
  portRanges,
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<String?>? ruleAction,
  final pulumi.Input<int?>? ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'egress': ?egress,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationAclRulePortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationAclRulePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
      'ruleAction': ?ruleAction,
      'ruleNumber': ?ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      egress: pulumi.decodeOptionalInput(map['egress'], pulumi.decodeBool),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationAclRulePortRange.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      ruleAction: pulumi.decodeOptionalInput(
        map['ruleAction'],
        pulumi.decodeString,
      ),
      ruleNumber: pulumi.decodeOptionalInput(
        map['ruleNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
