// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_kusto_pool_principal_assignment_args_doc}
/// Arguments for getKustoPoolPrincipalAssignment.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_kusto_pool_principal_assignment_args_doc}
class const GetKustoPoolPrincipalAssignmentArgs({
  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// The name of the Kusto principalAssignment.
  required final pulumi.Input<String> principalAssignmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kustoPoolName': kustoPoolName,
      'principalAssignmentName': principalAssignmentName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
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
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
