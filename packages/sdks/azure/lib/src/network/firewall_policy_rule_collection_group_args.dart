// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_collection_group_application_rule_collection.dart';
import 'firewall_policy_rule_collection_group_nat_rule_collection.dart';
import 'firewall_policy_rule_collection_group_network_rule_collection.dart';

/// {@template pulumi_network_firewall_policy_rule_collection_group_firewall_policy_rule_collection_group_args_doc}
/// The set of arguments for FirewallPolicyRuleCollectionGroup.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_rule_collection_group_firewall_policy_rule_collection_group_args_doc}
class const FirewallPolicyRuleCollectionGroupArgs({
  /// One or more `applicationRuleCollection` blocks as defined below.
  final pulumi.Input<
    List<FirewallPolicyRuleCollectionGroupApplicationRuleCollection>?
  >?
  applicationRuleCollections,

  /// The ID of the Firewall Policy where the Firewall Policy Rule Collection Group should exist. Changing this forces a new Firewall Policy Rule Collection Group to be created.
  required final pulumi.Input<String> firewallPolicyId,

  /// The name which should be used for this Firewall Policy Rule Collection Group. Changing this forces a new Firewall Policy Rule Collection Group to be created.
  final pulumi.Input<String?>? name,

  /// One or more `natRuleCollection` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyRuleCollectionGroupNatRuleCollection>?>?
  natRuleCollections,

  /// One or more `networkRuleCollection` blocks as defined below.
  final pulumi.Input<
    List<FirewallPolicyRuleCollectionGroupNetworkRuleCollection>?
  >?
  networkRuleCollections,

  /// The priority of the Firewall Policy Rule Collection Group. The range is 100-65000.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleCollectionGroupApplicationRuleCollection>,
            List<Map<String, dynamic>>
          >(
            applicationRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupApplicationRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firewallPolicyId': firewallPolicyId,
      'name': ?name,
      'natRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleCollectionGroupNatRuleCollection>,
            List<Map<String, dynamic>>
          >(
            natRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupNatRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleCollectionGroupNetworkRuleCollection>,
            List<Map<String, dynamic>>
          >(
            networkRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupNetworkRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationRuleCollections: pulumi.decodeOptionalInput(
        map['applicationRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupApplicationRuleCollection.fromMap,
        ),
      ),
      firewallPolicyId: pulumi.decodeInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natRuleCollections: pulumi.decodeOptionalInput(
        map['natRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupNatRuleCollection.fromMap,
        ),
      ),
      networkRuleCollections: pulumi.decodeOptionalInput(
        map['networkRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupNetworkRuleCollection.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
