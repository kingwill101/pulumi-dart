// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_gremlin_resource_gremlin_role_assignment_args_doc}
/// Arguments for getGremlinResourceGremlinRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_gremlin_resource_gremlin_role_assignment_args_doc}
class const GetGremlinResourceGremlinRoleAssignmentArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The GUID for the Role Assignment.
  required final pulumi.Input<String> roleAssignmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'roleAssignmentId': roleAssignmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleAssignmentId: pulumi.decodeInput(
        map['roleAssignmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
