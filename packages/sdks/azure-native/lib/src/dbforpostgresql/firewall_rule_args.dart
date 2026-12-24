// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_firewall_rule_args_doc}
/// The set of arguments for FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_firewall_rule_args_doc}
class const FirewallRuleArgs({
  /// IP address defining the end of the range of addresses of a firewall rule. Must be expressed in IPv4 format.
  required final pulumi.Input<String> endIpAddress,

  /// Name of the firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// IP address defining the start of the range of addresses of a firewall rule. Must be expressed in IPv4 format.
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
