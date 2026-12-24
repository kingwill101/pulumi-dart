// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_firewall_policy_rule_collection_group_draft_args_doc}
/// The set of arguments for FirewallPolicyRuleCollectionGroupDraft.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_rule_collection_group_draft_args_doc}
class const FirewallPolicyRuleCollectionGroupDraftArgs({
  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule Collection Group resource.
  final pulumi.Input<int?>? priority,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the FirewallPolicyRuleCollectionGroup.
  required final pulumi.Input<String> ruleCollectionGroupName,

  /// Group of Firewall Policy rule collections.
  final pulumi.Input<List<dynamic>?>? ruleCollections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallPolicyName': firewallPolicyName,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionGroupName': ruleCollectionGroupName,
      'ruleCollections': ?ruleCollections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionGroupName: pulumi.decodeInput(
        map['ruleCollectionGroupName'],
        pulumi.decodeString,
      ),
      ruleCollections: pulumi.decodeOptionalInput(
        map['ruleCollections'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
