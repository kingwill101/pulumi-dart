// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_mongo_cluster_firewall_rule_args_doc}
/// Arguments for getMongoClusterFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_mongo_cluster_firewall_rule_args_doc}
class const GetMongoClusterFirewallRuleArgs({
  /// The name of the mongo cluster firewall rule.
  required final pulumi.Input<String> firewallRuleName,

  /// The name of the mongo cluster.
  required final pulumi.Input<String> mongoClusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleName': firewallRuleName,
      'mongoClusterName': mongoClusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleName: pulumi.decodeInput(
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
    );
  }
}
