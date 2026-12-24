// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rule_variables_ip_set_ip_set.dart';

class const RuleGroupRuleGroupRuleVariablesIpSet({
  /// Configuration block that defines a set of IP addresses. See `ipSet` below for details.
  required final pulumi.Input<RuleGroupRuleGroupRuleVariablesIpSetIpSet> ipSet,

  /// Unique alphanumeric string to identify the `ipSet`.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSet':
          pulumi.Input.mapInputValue<
            RuleGroupRuleGroupRuleVariablesIpSetIpSet,
            Map<String, dynamic>
          >(ipSet, (value) => value.toMap()),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSet: pulumi.decodeObjectInput(
        map['ipSet'],
        RuleGroupRuleGroupRuleVariablesIpSetIpSet.fromMap,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
