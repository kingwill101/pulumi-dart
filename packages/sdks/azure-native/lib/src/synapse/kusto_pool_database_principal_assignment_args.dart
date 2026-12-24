// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_kusto_pool_database_principal_assignment_args_doc}
/// The set of arguments for KustoPoolDatabasePrincipalAssignment.
/// {@endtemplate}
/// {@macro pulumi_synapse_kusto_pool_database_principal_assignment_args_doc}
class const KustoPoolDatabasePrincipalAssignmentArgs({
  /// The name of the database in the Kusto pool.
  required final pulumi.Input<String> databaseName,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// The name of the Kusto principalAssignment.
  final pulumi.Input<String?>? principalAssignmentName,

  /// The principal ID assigned to the database principal. It can be a user email, application ID, or security group name.
  required final pulumi.Input<String> principalId,

  /// Principal type.
  required final pulumi.Input<dynamic> principalType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Database principal role.
  required final pulumi.Input<dynamic> role,

  /// The tenant id of the principal
  final pulumi.Input<String?>? tenantId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'kustoPoolName': kustoPoolName,
      'principalAssignmentName': ?principalAssignmentName,
      'principalId': principalId,
      'principalType': principalType,
      'resourceGroupName': resourceGroupName,
      'role': role,
      'tenantId': ?tenantId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
        pulumi.decodeString,
      ),
      principalAssignmentName: pulumi.decodeOptionalInput(
        map['principalAssignmentName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(map['principalType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], (value) => value),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
