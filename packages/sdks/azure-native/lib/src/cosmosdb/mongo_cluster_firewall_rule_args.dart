// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_mongo_cluster_firewall_rule_args_doc}
/// The set of arguments for MongoClusterFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_cluster_firewall_rule_args_doc}
class const MongoClusterFirewallRuleArgs({
  /// The end IP address of the mongo cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> endIpAddress,

  /// The name of the mongo cluster firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// The name of the mongo cluster.
  required final pulumi.Input<String> mongoClusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The start IP address of the mongo cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': endIpAddress,
      'firewallRuleName': ?firewallRuleName,
      'mongoClusterName': mongoClusterName,
      'resourceGroupName': resourceGroupName,
      'startIpAddress': startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      mongoClusterName: pulumi.decodeInput(
        map['mongoClusterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
