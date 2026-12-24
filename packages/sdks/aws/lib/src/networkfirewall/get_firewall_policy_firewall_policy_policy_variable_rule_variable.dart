// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_policy_variable_rule_variable_ip_set.dart';

class const GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariable({
  /// Set of IP addresses. See `ipSet` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet>
  >
  ipSets,

  /// Alphanumeric string that identifies the `ipSet`.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSets':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet
            >,
            List<Map<String, dynamic>>
          >(
            ipSets,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSets: pulumi.decodeInput(
        map['ipSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet
              .fromMap,
        ),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
