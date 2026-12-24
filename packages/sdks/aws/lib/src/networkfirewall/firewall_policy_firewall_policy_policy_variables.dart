// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_policy_variables_rule_variable.dart';

class const FirewallPolicyFirewallPolicyPolicyVariables({
  final pulumi.Input<
    List<FirewallPolicyFirewallPolicyPolicyVariablesRuleVariable>?
  >?
  ruleVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyFirewallPolicyPolicyVariablesRuleVariable>,
            List<Map<String, dynamic>>
          >(
            ruleVariables,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyFirewallPolicyPolicyVariablesRuleVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleVariables: pulumi.decodeOptionalInput(
        map['ruleVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyFirewallPolicyPolicyVariablesRuleVariable.fromMap,
        ),
      ),
    );
  }
}
