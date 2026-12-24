// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_postgresql_coordinator_configuration_postgresql_coordinator_configuration_args_doc}
/// The set of arguments for PostgresqlCoordinatorConfiguration.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_postgresql_coordinator_configuration_postgresql_coordinator_configuration_args_doc}
class const PostgresqlCoordinatorConfigurationArgs({
  /// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster where we want to change configuration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterId,

  /// The name of the Coordinator Configuration on Azure Cosmos DB for PostgreSQL Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The value of the Coordinator Configuration on Azure Cosmos DB for PostgreSQL Cluster.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'name': ?name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
