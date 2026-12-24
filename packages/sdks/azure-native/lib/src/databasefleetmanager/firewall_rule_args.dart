// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rule_properties.dart';

/// {@template pulumi_databasefleetmanager_firewall_rule_args_doc}
/// The set of arguments for FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_databasefleetmanager_firewall_rule_args_doc}
class const FirewallRuleArgs({
  /// Name of the firewall rule.
  final pulumi.Input<String?>? firewallRuleName,

  /// Name of the database fleet.
  required final pulumi.Input<String> fleetName,

  /// Name of the fleetspace.
  required final pulumi.Input<String> fleetspaceName,

  /// A Firewall rule properties.
  final pulumi.Input<FirewallRuleProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleName': ?firewallRuleName,
      'fleetName': fleetName,
      'fleetspaceName': fleetspaceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleName: pulumi.decodeOptionalInput(
        map['firewallRuleName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceName: pulumi.decodeInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FirewallRuleProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
