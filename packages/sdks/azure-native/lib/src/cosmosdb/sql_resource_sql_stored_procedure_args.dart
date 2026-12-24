// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_update_options.dart';
import 'sql_stored_procedure_resource.dart';

/// {@template pulumi_cosmosdb_sql_resource_sql_stored_procedure_args_doc}
/// The set of arguments for SqlResourceSqlStoredProcedure.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_resource_sql_stored_procedure_args_doc}
class const SqlResourceSqlStoredProcedureArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB container name.
  required final pulumi.Input<String> containerName,

  /// Cosmos DB database name.
  required final pulumi.Input<String> databaseName,

  /// The location of the resource group to which the resource belongs.
  final pulumi.Input<String?>? location,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  final pulumi.Input<CreateUpdateOptions?>? options,

  /// The standard JSON format of a storedProcedure
  required final pulumi.Input<SqlStoredProcedureResource> resource,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB storedProcedure name.
  final pulumi.Input<String?>? storedProcedureName,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'containerName': containerName,
      'databaseName': databaseName,
      'location': ?location,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            CreateUpdateOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'resource':
          pulumi.Input.mapInputValue<
            SqlStoredProcedureResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storedProcedureName': ?storedProcedureName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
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
        SqlStoredProcedureResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storedProcedureName: pulumi.decodeOptionalInput(
        map['storedProcedureName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
