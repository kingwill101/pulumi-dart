// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_policy_variables_rule_variable_ip_set.dart';

class const FirewallPolicyFirewallPolicyPolicyVariablesRuleVariable({
  /// Configuration block that defines a set of IP addresses. See `ipSet` Block below for details.
  required final pulumi.Input<
    FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSet
  >
  ipSet,

  /// Alphanumeric string to identify the `ipSet`. Valid values: `HOME_NET`
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSet':
          pulumi.Input.mapInputValue<
            FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSet,
            Map<String, dynamic>
          >(ipSet, (value) => value.toMap()),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSet: pulumi.decodeObjectInput(
        map['ipSet'],
        FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSet.fromMap,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
