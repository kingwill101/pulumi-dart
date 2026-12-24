// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_cluster_principal_assignment_cluster_principal_assignment_args_doc}
/// The set of arguments for ClusterPrincipalAssignment.
/// {@endtemplate}
/// {@macro pulumi_kusto_cluster_principal_assignment_cluster_principal_assignment_args_doc}
class const ClusterPrincipalAssignmentArgs({
  /// The name of the cluster in which to create the resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterName,

  /// The name of the Kusto cluster principal assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The object id of the principal. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalId,

  /// The type of the principal. Valid values include `App`, `Group`, `User`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalType,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The cluster role assigned to the principal. Valid values include `AllDatabasesAdmin`, `AllDatabasesViewer`, and `AllDatabasesMonitor`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> role,

  /// The tenant id in which the principal resides. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'name': ?name,
      'principalId': principalId,
      'principalType': principalType,
      'resourceGroupName': resourceGroupName,
      'role': role,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
