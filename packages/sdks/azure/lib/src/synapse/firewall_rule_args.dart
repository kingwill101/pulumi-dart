// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_firewall_rule_firewall_rule_args_doc}
/// The set of arguments for FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_synapse_firewall_rule_firewall_rule_args_doc}
class const FirewallRuleArgs({
  /// The ending IP address to allow through the firewall for this rule.
  ///
  /// &gt; **Note:** The Azure feature `Allow access to Azure services` can be enabled by setting `startIpAddress` and `endIpAddress` to `0.0.0.0`.
  ///
  /// &gt; **Note:** The Azure feature `Allow access to Azure services` requires the `name` to be `AllowAllWindowsAzureIps`.
  required final pulumi.Input<String> endIpAddress,

  /// The Name of the firewall rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The starting IP address to allow through the firewall for this rule.
  required final pulumi.Input<String> startIpAddress,

  /// The ID of the Synapse Workspace on which to create the Firewall Rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': endIpAddress,
      'name': ?name,
      'startIpAddress': startIpAddress,
      'synapseWorkspaceId': synapseWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
