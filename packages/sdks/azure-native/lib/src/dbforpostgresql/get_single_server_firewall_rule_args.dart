// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_get_single_server_firewall_rule_args_doc}
/// Arguments for getSingleServerFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_get_single_server_firewall_rule_args_doc}
class const GetSingleServerFirewallRuleArgs({
  /// The name of the server firewall rule.
  required final pulumi.Input<String> firewallRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleName': firewallRuleName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleName: pulumi.decodeInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
