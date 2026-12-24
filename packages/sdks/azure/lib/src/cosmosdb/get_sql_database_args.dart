// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_sql_database_get_sql_database_args_doc}
/// Arguments for getSqlDatabase.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_sql_database_get_sql_database_args_doc}
class const GetSqlDatabaseArgs({
  /// The name of the Cosmos DB SQL Database to create the table within.
  required final pulumi.Input<String> accountName,

  /// Specifies the name of the Cosmos DB SQL Database.
  required final pulumi.Input<String> name,

  /// The name of the resource group in which the Cosmos DB SQL Database is created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
