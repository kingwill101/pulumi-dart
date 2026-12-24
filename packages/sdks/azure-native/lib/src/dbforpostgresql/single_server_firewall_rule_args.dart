// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_single_server_firewall_rule_args_doc}
/// The set of arguments for SingleServerFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_single_server_firewall_rule_args_doc}
class const SingleServerFirewallRuleArgs({
  /// The end IP address of the server firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> endIpAddress,

  /// The name of the server firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The start IP address of the server firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': endIpAddress,
      'firewallRuleName': ?firewallRuleName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
