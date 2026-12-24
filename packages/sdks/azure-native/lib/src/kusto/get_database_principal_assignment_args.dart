// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_get_database_principal_assignment_args_doc}
/// Arguments for getDatabasePrincipalAssignment.
/// {@endtemplate}
/// {@macro pulumi_kusto_get_database_principal_assignment_args_doc}
class const GetDatabasePrincipalAssignmentArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the database in the Kusto cluster.
  required final pulumi.Input<String> databaseName,

  /// The name of the Kusto principalAssignment.
  required final pulumi.Input<String> principalAssignmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'databaseName': databaseName,
      'principalAssignmentName': principalAssignmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      principalAssignmentName: pulumi.decodeInput(
        map['principalAssignmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
