// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_sql_resource_sql_user_defined_function_args_doc}
/// Arguments for getSqlResourceSqlUserDefinedFunction.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_sql_resource_sql_user_defined_function_args_doc}
class const GetSqlResourceSqlUserDefinedFunctionArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Cosmos DB container name.
  required final pulumi.Input<String> containerName,

  /// Cosmos DB database name.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB userDefinedFunction name.
  required final pulumi.Input<String> userDefinedFunctionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'containerName': containerName,
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'userDefinedFunctionName': userDefinedFunctionName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userDefinedFunctionName: pulumi.decodeInput(
        map['userDefinedFunctionName'],
        pulumi.decodeString,
      ),
    );
  }
}
