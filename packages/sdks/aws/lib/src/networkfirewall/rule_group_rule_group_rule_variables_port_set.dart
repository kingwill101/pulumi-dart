// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rule_variables_port_set_port_set.dart';

class const RuleGroupRuleGroupRuleVariablesPortSet({
  /// Unique alphanumeric string to identify the `portSet`.
  required final pulumi.Input<String> key,

  /// Configuration block that defines a set of port ranges. See `portSet` below for details.
  required final pulumi.Input<RuleGroupRuleGroupRuleVariablesPortSetPortSet>
  portSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'portSet':
          pulumi.Input.mapInputValue<
            RuleGroupRuleGroupRuleVariablesPortSetPortSet,
            Map<String, dynamic>
          >(portSet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      portSet: pulumi.decodeObjectInput(
        map['portSet'],
        RuleGroupRuleGroupRuleVariablesPortSetPortSet.fromMap,
      ),
    );
  }
}
