// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_forward_path_component_acl_rule_port_range.dart';

class const NetworkInsightsAnalysisForwardPathComponentAclRule({
  final pulumi.Input<String?>? cidr,
  final pulumi.Input<bool?>? egress,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentAclRulePortRange>?
  >?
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
            List<NetworkInsightsAnalysisForwardPathComponentAclRulePortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentAclRulePortRange,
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
          NetworkInsightsAnalysisForwardPathComponentAclRulePortRange.fromMap,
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
