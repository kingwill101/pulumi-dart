// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_virtual_cluster_config_kubernetes_cluster_config_gke_cluster_config_node_pool_target_node_pool_config_autoscaling.dart';
import 'cluster_virtual_cluster_config_kubernetes_cluster_config_gke_cluster_config_node_pool_target_node_pool_config_config.dart';

class const ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfig({
  /// The autoscaler configuration for this node pool.
  /// The autoscaler is enabled only when a valid configuration is present.
  final pulumi.Input<
    ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigAutoscaling?
  >?
  autoscaling,

  /// The node pool configuration.
  final pulumi.Input<
    ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigConfig?
  >?
  config,

  /// The list of Compute Engine zones where node pool nodes associated
  /// with a Dataproc on GKE virtual cluster will be located.
  /// - - -
  required final pulumi.Input<List<String>> locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'locations': locations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigAutoscaling
            .fromMap,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigConfig
            .fromMap,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
