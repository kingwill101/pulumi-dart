// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_update_options.dart';
import 'gremlin_graph_resource.dart';

/// {@template pulumi_cosmosdb_gremlin_resource_gremlin_graph_args_doc}
/// The set of arguments for GremlinResourceGremlinGraph.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_gremlin_resource_gremlin_graph_args_doc}
class const GremlinResourceGremlinGraphArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB database name.
  required final pulumi.Input<String> databaseName,

  /// Cosmos DB graph name.
  final pulumi.Input<String?>? graphName,

  /// The location of the resource group to which the resource belongs.
  final pulumi.Input<String?>? location,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  final pulumi.Input<CreateUpdateOptions?>? options,

  /// The standard JSON format of a Gremlin graph
  required final pulumi.Input<GremlinGraphResource> resource,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'databaseName': databaseName,
      'graphName': ?graphName,
      'location': ?location,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            CreateUpdateOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'resource':
          pulumi.Input.mapInputValue<
            GremlinGraphResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        CreateUpdateOptions.fromMap,
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        GremlinGraphResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
