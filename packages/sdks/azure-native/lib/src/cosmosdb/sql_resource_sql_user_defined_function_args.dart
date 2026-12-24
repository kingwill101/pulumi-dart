// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_update_options.dart';
import 'sql_user_defined_function_resource.dart';

/// {@template pulumi_cosmosdb_sql_resource_sql_user_defined_function_args_doc}
/// The set of arguments for SqlResourceSqlUserDefinedFunction.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_resource_sql_user_defined_function_args_doc}
class const SqlResourceSqlUserDefinedFunctionArgs({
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

  /// The standard JSON format of a userDefinedFunction
  required final pulumi.Input<SqlUserDefinedFunctionResource> resource,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final pulumi.Input<Map<String, String>?>? tags,

  /// Cosmos DB userDefinedFunction name.
  final pulumi.Input<String?>? userDefinedFunctionName,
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
            SqlUserDefinedFunctionResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'userDefinedFunctionName': ?userDefinedFunctionName,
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
        SqlUserDefinedFunctionResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userDefinedFunctionName: pulumi.decodeOptionalInput(
        map['userDefinedFunctionName'],
        pulumi.decodeString,
      ),
    );
  }
}
