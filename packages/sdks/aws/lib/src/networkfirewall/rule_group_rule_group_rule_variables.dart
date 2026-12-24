// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rule_variables_ip_set.dart';
import 'rule_group_rule_group_rule_variables_port_set.dart';

class const RuleGroupRuleGroupRuleVariables({
  /// Set of configuration blocks that define IP address information. See `ipSets` below for details.
  final pulumi.Input<List<RuleGroupRuleGroupRuleVariablesIpSet>?>? ipSets,

  /// Set of configuration blocks that define port range information. See `portSets` below for details.
  final pulumi.Input<List<RuleGroupRuleGroupRuleVariablesPortSet>?>? portSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleGroupRuleVariablesIpSet>,
            List<Map<String, dynamic>>
          >(
            ipSets,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRuleVariablesIpSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleGroupRuleVariablesPortSet>,
            List<Map<String, dynamic>>
          >(
            portSets,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRuleVariablesPortSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSets: pulumi.decodeOptionalInput(
        map['ipSets'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRuleVariablesIpSet.fromMap,
        ),
      ),
      portSets: pulumi.decodeOptionalInput(
        map['portSets'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRuleVariablesPortSet.fromMap,
        ),
      ),
    );
  }
}
