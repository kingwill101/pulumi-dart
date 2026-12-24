// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_ipv6_firewall_rule_args_doc}
/// The set of arguments for IPv6FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_sql_ipv6_firewall_rule_args_doc}
class const IPv6FirewallRuleArgs({
  /// The end IP address of the firewall rule. Must be IPv6 format. Must be greater than or equal to startIpv6Address.
  final pulumi.Input<String?>? endIPv6Address,

  /// The name of the firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The start IP address of the firewall rule. Must be IPv6 format.
  final pulumi.Input<String?>? startIPv6Address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIPv6Address': ?endIPv6Address,
      'firewallRuleName': ?firewallRuleName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'startIPv6Address': ?startIPv6Address,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIPv6Address: pulumi.decodeOptionalInput(
        map['endIPv6Address'],
        pulumi.decodeString,
      ),
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      startIPv6Address: pulumi.decodeOptionalInput(
        map['startIPv6Address'],
        pulumi.decodeString,
      ),
    );
  }
}
