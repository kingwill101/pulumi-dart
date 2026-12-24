// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_sql_role_assignment_sql_role_assignment_args_doc}
/// The set of arguments for SqlRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_role_assignment_sql_role_assignment_args_doc}
class const SqlRoleAssignmentArgs({
  /// The name of the Cosmos DB Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// The GUID as the name of the Cosmos DB SQL Role Assignment - one will be generated if not specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Principal (Client) in Azure Active Directory. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalId,

  /// The name of the Resource Group in which the Cosmos DB SQL Role Assignment is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource ID of the Cosmos DB SQL Role Definition.
  required final pulumi.Input<String> roleDefinitionId,

  /// The data plane resource path for which access is being granted through this Cosmos DB SQL Role Assignment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': ?name,
      'principalId': principalId,
      'resourceGroupName': resourceGroupName,
      'roleDefinitionId': roleDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
