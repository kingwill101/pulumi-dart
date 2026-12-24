// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_policy_variable_rule_variable.dart';

class const GetFirewallPolicyFirewallPolicyPolicyVariable({
  /// Variables used to override default Suricata settings. See `ruleVariables` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariable>
  >
  ruleVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleVariables':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariable>,
            List<Map<String, dynamic>>
          >(
            ruleVariables,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleVariables: pulumi.decodeInput(
        map['ruleVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariable.fromMap,
        ),
      ),
    );
  }
}
