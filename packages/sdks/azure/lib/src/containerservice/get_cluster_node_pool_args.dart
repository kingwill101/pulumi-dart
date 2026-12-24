// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_cluster_node_pool_get_cluster_node_pool_args_doc}
/// Arguments for getClusterNodePool.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_cluster_node_pool_get_cluster_node_pool_args_doc}
class const GetClusterNodePoolArgs({
  /// The Name of the Kubernetes Cluster where this Node Pool is located.
  required final pulumi.Input<String> kubernetesClusterName,

  /// The name of this Kubernetes Cluster Node Pool.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Kubernetes Cluster exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesClusterName': kubernetesClusterName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesClusterName: pulumi.decodeInput(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
