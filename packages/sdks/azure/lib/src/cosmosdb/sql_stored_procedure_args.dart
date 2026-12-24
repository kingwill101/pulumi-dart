// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_sql_stored_procedure_sql_stored_procedure_args_doc}
/// The set of arguments for SqlStoredProcedure.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_stored_procedure_sql_stored_procedure_args_doc}
class const SqlStoredProcedureArgs({
  /// The name of the Cosmos DB Account to create the stored procedure within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// The body of the stored procedure.
  required final pulumi.Input<String> body,

  /// The name of the Cosmos DB SQL Container to create the stored procedure within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerName,

  /// The name of the Cosmos DB SQL Database to create the stored procedure within. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// Specifies the name of the Cosmos DB SQL Stored Procedure. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Cosmos DB SQL Database is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'body': body,
      'containerName': containerName,
      'databaseName': databaseName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
