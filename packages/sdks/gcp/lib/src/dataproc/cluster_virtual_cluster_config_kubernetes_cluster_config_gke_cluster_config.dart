// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_virtual_cluster_config_kubernetes_cluster_config_gke_cluster_config_node_pool_target.dart';

class const ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfig({
  /// A target GKE cluster to deploy to. It must be in the same project and region as the Dataproc cluster
  /// (the GKE cluster can be zonal or regional)
  final pulumi.Input<String?>? gkeClusterTarget,

  /// GKE node pools where workloads will be scheduled. At least one node pool must be assigned the `DEFAULT`
  /// GkeNodePoolTarget.Role. If a GkeNodePoolTarget is not specified, Dataproc constructs a `DEFAULT` GkeNodePoolTarget.
  /// Each role can be given to only one GkeNodePoolTarget. All node pools must have the same location settings.
  final pulumi.Input<
    List<
      ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTarget
    >?
  >?
  nodePoolTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusterTarget': ?gkeClusterTarget,
      'nodePoolTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTarget
            >,
            List<Map<String, dynamic>>
          >(
            nodePoolTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusterTarget: pulumi.decodeOptionalInput(
        map['gkeClusterTarget'],
        pulumi.decodeString,
      ),
      nodePoolTargets: pulumi.decodeOptionalInput(
        map['nodePoolTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTarget
              .fromMap,
        ),
      ),
    );
  }
}
