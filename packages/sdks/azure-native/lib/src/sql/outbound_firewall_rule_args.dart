// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_outbound_firewall_rule_args_doc}
/// The set of arguments for OutboundFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_sql_outbound_firewall_rule_args_doc}
class const OutboundFirewallRuleArgs({
  final pulumi.Input<String?>? outboundRuleFqdn,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundRuleFqdn': ?outboundRuleFqdn,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundRuleFqdn: pulumi.decodeOptionalInput(
        map['outboundRuleFqdn'],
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
