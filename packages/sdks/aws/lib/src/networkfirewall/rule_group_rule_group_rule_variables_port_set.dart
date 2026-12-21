// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'rule_group_rule_group_rule_variables_port_set_port_set.dart';

class RuleGroupRuleGroupRuleVariablesPortSet {
  /// Unique alphanumeric string to identify the `portSet`.
  final pulumi.Input<String> key;
  /// Configuration block that defines a set of port ranges. See `portSet` below for details.
  final pulumi.Input<RuleGroupRuleGroupRuleVariablesPortSetPortSet> portSet;

  /// Creates a new [RuleGroupRuleGroupRuleVariablesPortSet].
  /// [key] Unique alphanumeric string to identify the `portSet`.
  /// [portSet] Configuration block that defines a set of port ranges. See `portSet` below for details.
  const RuleGroupRuleGroupRuleVariablesPortSet({
    required this.key,
    required this.portSet,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'portSet': pulumi.Input.mapInputValue<RuleGroupRuleGroupRuleVariablesPortSetPortSet, Map<String, dynamic>>(portSet, (value) => value.toMap()),
    };
  }

  factory RuleGroupRuleGroupRuleVariablesPortSet.fromMap(Map<String, dynamic> map) {
    return RuleGroupRuleGroupRuleVariablesPortSet(
      key: pulumi.Input.fromValue(map['key'] as String),
      portSet: pulumi.Input.fromValue(RuleGroupRuleGroupRuleVariablesPortSetPortSet.fromMap((map['portSet']! as Map).cast<String, dynamic>())),
    );
  }
}
