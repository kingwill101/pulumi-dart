// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_horizondb_get_horizon_db_firewall_rule_args_doc}
/// Arguments for getHorizonDbFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_horizondb_get_horizon_db_firewall_rule_args_doc}
class const GetHorizonDbFirewallRuleArgs({
  /// The name of the HorizonDB cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the HorizonDB firewall rule.
  required final pulumi.Input<String> firewallRuleName,

  /// The name of the HorizonDB pool.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'firewallRuleName': firewallRuleName,
      'poolName': poolName,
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
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
