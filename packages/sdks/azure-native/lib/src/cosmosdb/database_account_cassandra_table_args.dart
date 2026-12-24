// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_table_resource.dart';

/// {@template pulumi_cosmosdb_database_account_cassandra_table_args_doc}
/// The set of arguments for DatabaseAccountCassandraTable.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_database_account_cassandra_table_args_doc}
class const DatabaseAccountCassandraTableArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB keyspace name.
  required final pulumi.Input<String> keyspaceName,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  required final pulumi.Input<Map<String, String>> options,

  /// The standard JSON format of a Cassandra table
  required final pulumi.Input<CassandraTableResource> resource,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'keyspaceName': keyspaceName,
      'options': options,
      'resource':
          pulumi.Input.mapInputValue<
            CassandraTableResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      keyspaceName: pulumi.decodeInput(
        map['keyspaceName'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        CassandraTableResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
