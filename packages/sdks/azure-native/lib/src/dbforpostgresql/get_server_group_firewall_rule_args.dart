// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_get_server_group_firewall_rule_args_doc}
/// Arguments for getServerGroupFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_get_server_group_firewall_rule_args_doc}
class const GetServerGroupFirewallRuleArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the cluster firewall rule.
  required final pulumi.Input<String> firewallRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'firewallRuleName': firewallRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      firewallRuleName: pulumi.decodeInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
