// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_sql_role_definition_get_sql_role_definition_args_doc}
/// Arguments for getSqlRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_sql_role_definition_get_sql_role_definition_args_doc}
class const GetSqlRoleDefinitionArgs({
  /// The name of the Cosmos DB Account.
  required final pulumi.Input<String> accountName,

  /// The name of the Resource Group in which the Cosmos DB SQL Role Definition is created.
  required final pulumi.Input<String> resourceGroupName,

  /// The GUID as the name of the Cosmos DB SQL Role Definition.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
