// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gremlin_graph_resource.dart';

/// {@template pulumi_cosmosdb_database_account_gremlin_graph_args_doc}
/// The set of arguments for DatabaseAccountGremlinGraph.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_database_account_gremlin_graph_args_doc}
class const DatabaseAccountGremlinGraphArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB database name.
  required final pulumi.Input<String> databaseName,

  /// Cosmos DB graph name.
  final pulumi.Input<String?>? graphName,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  required final pulumi.Input<Map<String, String>> options,

  /// The standard JSON format of a Gremlin graph
  required final pulumi.Input<GremlinGraphResource> resource,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'databaseName': databaseName,
      'graphName': ?graphName,
      'options': options,
      'resource':
          pulumi.Input.mapInputValue<
            GremlinGraphResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      graphName: pulumi.decodeOptionalInput(
        map['graphName'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        GremlinGraphResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
