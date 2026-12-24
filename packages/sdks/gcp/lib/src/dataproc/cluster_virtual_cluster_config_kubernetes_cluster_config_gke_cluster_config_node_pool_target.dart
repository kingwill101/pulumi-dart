// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_virtual_cluster_config_kubernetes_cluster_config_gke_cluster_config_node_pool_target_node_pool_config.dart';

class const ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTarget({
  /// The target GKE node pool.
  required final pulumi.Input<String> nodePool,

  /// The configuration for the GKE node pool.
  /// If specified, Dataproc attempts to create a node pool with the specified shape.
  /// If one with the same name already exists, it is verified against all specified fields.
  /// If a field differs, the virtual cluster creation will fail.
  final pulumi.Input<
    ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfig?
  >?
  nodePoolConfig,

  /// The roles associated with the GKE node pool.
  /// One of `"DEFAULT"`, `"CONTROLLER"`, `"SPARK_DRIVER"` or `"SPARK_EXECUTOR"`.
  required final pulumi.Input<List<String>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePool': nodePool,
      'nodePoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfig,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
      'roles': roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePool: pulumi.decodeInput(map['nodePool'], pulumi.decodeString),
      nodePoolConfig: pulumi.decodeOptionalObjectInput(
        map['nodePoolConfig'],
        ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfig
            .fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
