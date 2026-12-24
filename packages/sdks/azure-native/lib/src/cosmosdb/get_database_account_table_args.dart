// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_database_account_table_args_doc}
/// Arguments for getDatabaseAccountTable.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_database_account_table_args_doc}
class const GetDatabaseAccountTableArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Name of an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB table name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
