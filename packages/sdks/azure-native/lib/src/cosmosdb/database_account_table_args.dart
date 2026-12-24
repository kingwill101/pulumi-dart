// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_resource.dart';

/// {@template pulumi_cosmosdb_database_account_table_args_doc}
/// The set of arguments for DatabaseAccountTable.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_database_account_table_args_doc}
class const DatabaseAccountTableArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// A key-value pair of options to be applied for the request. This corresponds to the headers sent with the request.
  required final pulumi.Input<Map<String, String>> options,

  /// The standard JSON format of a Table
  required final pulumi.Input<TableResource> resource,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'options': options,
      'resource':
          pulumi.Input.mapInputValue<TableResource, Map<String, dynamic>>(
            resource,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        TableResource.fromMap,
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
