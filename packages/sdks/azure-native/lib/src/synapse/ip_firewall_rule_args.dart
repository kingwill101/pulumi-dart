// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_ip_firewall_rule_args_doc}
/// The set of arguments for IpFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_synapse_ip_firewall_rule_args_doc}
class const IpFirewallRuleArgs({
  /// The end IP address of the firewall rule. Must be IPv4 format. Must be greater than or equal to startIpAddress
  final pulumi.Input<String?>? endIpAddress,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The IP firewall rule name
  final pulumi.Input<String?>? ruleName,

  /// The start IP address of the firewall rule. Must be IPv4 format
  final pulumi.Input<String?>? startIpAddress,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': ?endIpAddress,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'startIpAddress': ?startIpAddress,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeOptionalInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      startIpAddress: pulumi.decodeOptionalInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
