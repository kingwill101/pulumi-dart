// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_outbound_firewall_rule_outbound_firewall_rule_args_doc}
/// The set of arguments for OutboundFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_mssql_outbound_firewall_rule_outbound_firewall_rule_args_doc}
class const OutboundFirewallRuleArgs({
  /// The name of the outbound firewall rule. This should be a FQDN. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the SQL Server on which to create the Outbound Firewall Rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'serverId': serverId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
    );
  }
}
