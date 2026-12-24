// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizon_db_firewall_rule_properties.dart';

/// {@template pulumi_horizondb_horizon_db_firewall_rule_args_doc}
/// The set of arguments for HorizonDbFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_horizondb_horizon_db_firewall_rule_args_doc}
class const HorizonDbFirewallRuleArgs({
  /// The name of the HorizonDB cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the HorizonDB firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// The name of the HorizonDB pool.
  required final pulumi.Input<String> poolName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<HorizonDbFirewallRuleProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'firewallRuleName': ?firewallRuleName,
      'poolName': poolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HorizonDbFirewallRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HorizonDbFirewallRuleProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
