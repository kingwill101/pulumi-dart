// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_firewall_policy_rule_group_args_doc}
/// Arguments for getFirewallPolicyRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_firewall_policy_rule_group_args_doc}
class const GetFirewallPolicyRuleGroupArgs({
  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the FirewallPolicyRuleGroup.
  required final pulumi.Input<String> ruleGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallPolicyName': firewallPolicyName,
      'resourceGroupName': resourceGroupName,
      'ruleGroupName': ruleGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
