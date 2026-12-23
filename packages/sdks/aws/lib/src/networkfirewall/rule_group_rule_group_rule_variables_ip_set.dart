// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'rule_group_rule_group_rule_variables_ip_set_ip_set.dart';

class RuleGroupRuleGroupRuleVariablesIpSet {
  /// Configuration block that defines a set of IP addresses. See `ipSet` below for details.
  final pulumi.Input<RuleGroupRuleGroupRuleVariablesIpSetIpSet> ipSet;
  /// Unique alphanumeric string to identify the `ipSet`.
  final pulumi.Input<String> key;

  /// Creates a new [RuleGroupRuleGroupRuleVariablesIpSet].
  /// [ipSet] Configuration block that defines a set of IP addresses. See `ipSet` below for details.
  /// [key] Unique alphanumeric string to identify the `ipSet`.
  const RuleGroupRuleGroupRuleVariablesIpSet({
    required this.ipSet,
    required this.key,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSet': pulumi.Input.mapInputValue<RuleGroupRuleGroupRuleVariablesIpSetIpSet, Map<String, dynamic>>(ipSet, (value) => value.toMap()),
      'key': key,
    };
  }

  factory RuleGroupRuleGroupRuleVariablesIpSet.fromMap(Map<String, dynamic> map) {
    return RuleGroupRuleGroupRuleVariablesIpSet(
      ipSet: pulumi.Input.fromValue(RuleGroupRuleGroupRuleVariablesIpSetIpSet.fromMap((map['ipSet']! as Map).cast<String, dynamic>())),
      key: pulumi.Input.fromValue(map['key'] as String),
    );
  }
}
