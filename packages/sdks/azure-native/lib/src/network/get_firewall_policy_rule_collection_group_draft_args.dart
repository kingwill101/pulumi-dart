// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_firewall_policy_rule_collection_group_draft_args_doc}
/// Arguments for getFirewallPolicyRuleCollectionGroupDraft.
/// {@endtemplate}
/// {@macro pulumi_network_get_firewall_policy_rule_collection_group_draft_args_doc}
class const GetFirewallPolicyRuleCollectionGroupDraftArgs({
  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the FirewallPolicyRuleCollectionGroup.
  required final pulumi.Input<String> ruleCollectionGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallPolicyName': firewallPolicyName,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionGroupName': ruleCollectionGroupName,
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
      ruleCollectionGroupName: pulumi.decodeInput(
        map['ruleCollectionGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
