// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_postgresql_firewall_rule_postgresql_firewall_rule_args_doc}
/// The set of arguments for PostgresqlFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_postgresql_firewall_rule_postgresql_firewall_rule_args_doc}
class const PostgresqlFirewallRuleArgs({
  /// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterId,

  /// The end IP address of the Azure Cosmos DB for PostgreSQL Firewall Rule.
  required final pulumi.Input<String> endIpAddress,

  /// The name which should be used for the Azure Cosmos DB for PostgreSQL Firewall Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The start IP address of the Azure Cosmos DB for PostgreSQL Firewall Rule.
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'endIpAddress': endIpAddress,
      'name': ?name,
      'startIpAddress': startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
