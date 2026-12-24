// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_server_group_firewall_rule_args_doc}
/// The set of arguments for ServerGroupFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_server_group_firewall_rule_args_doc}
class const ServerGroupFirewallRuleArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The end IP address of the cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> endIpAddress,

  /// The name of the cluster firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The start IP address of the cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'endIpAddress': endIpAddress,
      'firewallRuleName': ?firewallRuleName,
      'resourceGroupName': resourceGroupName,
      'startIpAddress': startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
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
