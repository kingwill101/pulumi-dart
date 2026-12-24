// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_postgresql_role_postgresql_role_args_doc}
/// The set of arguments for PostgresqlRole.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_postgresql_role_postgresql_role_args_doc}
class const PostgresqlRoleArgs({
  /// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterId,

  /// The name which should be used for this Azure Cosmos DB for PostgreSQL Role. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The password of the Azure Cosmos DB for PostgreSQL Role. Changing this forces a new resource to be created.
  required final pulumi.Input<String> password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'name': ?name,
      'password': password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
    );
  }
}
