// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_cassandra_resource_cassandra_role_assignment_args_doc}
/// The set of arguments for CassandraResourceCassandraRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_cassandra_resource_cassandra_role_assignment_args_doc}
class const CassandraResourceCassandraRoleAssignmentArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// The unique identifier for the associated AAD principal in the AAD graph to which access is being granted through this Cassandra Role Assignment. Tenant ID for the principal is inferred using the tenant associated with the subscription.
  final pulumi.Input<String?>? principalId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The GUID for the Role Assignment.
  final pulumi.Input<String?>? roleAssignmentId,

  /// The unique identifier for the associated Role Definition.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The data plane resource path for which access is being granted through this Cassandra Role Assignment.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'principalId': ?principalId,
      'resourceGroupName': resourceGroupName,
      'roleAssignmentId': ?roleAssignmentId,
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleAssignmentId: pulumi.decodeOptionalInput(
        map['roleAssignmentId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
