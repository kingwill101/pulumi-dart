// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_node_pool_target_response.dart';
import 'namespaced_gke_deployment_target_response.dart';

/// The cluster's GKE config.
class const GkeClusterConfigResponse({
  /// Optional. A target GKE cluster to deploy to. It must be in the same project and region as the Dataproc cluster (the GKE cluster can be zonal or regional). Format: 'projects/{project}/locations/{location}/clusters/{cluster_id}'
  required final pulumi.Input<String> gkeClusterTarget,

  /// Optional. Deprecated. Use gkeClusterTarget. Used only for the deprecated beta. A target for the deployment.
  required final pulumi.Input<NamespacedGkeDeploymentTargetResponse>
  namespacedGkeDeploymentTarget,

  /// Optional. GKE node pools where workloads will be scheduled. At least one node pool must be assigned the DEFAULT GkeNodePoolTarget.Role. If a GkeNodePoolTarget is not specified, Dataproc constructs a DEFAULT GkeNodePoolTarget. Each role can be given to only one GkeNodePoolTarget. All node pools must have the same location settings.
  required final pulumi.Input<List<GkeNodePoolTargetResponse>> nodePoolTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusterTarget': gkeClusterTarget,
      'namespacedGkeDeploymentTarget':
          pulumi.Input.mapInputValue<
            NamespacedGkeDeploymentTargetResponse,
            Map<String, dynamic>
          >(namespacedGkeDeploymentTarget, (value) => value.toMap()),
      'nodePoolTarget':
          pulumi.Input.mapInputValue<
            List<GkeNodePoolTargetResponse>,
            List<Map<String, dynamic>>
          >(
            nodePoolTarget,
            (value) =>
                pulumi.Input.encodeList<
                  GkeNodePoolTargetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusterTarget: pulumi.decodeInput(
        map['gkeClusterTarget'],
        pulumi.decodeString,
      ),
      namespacedGkeDeploymentTarget: pulumi.decodeObjectInput(
        map['namespacedGkeDeploymentTarget'],
        NamespacedGkeDeploymentTargetResponse.fromMap,
      ),
      nodePoolTarget: pulumi.decodeInput(
        map['nodePoolTarget'],
        (value) =>
            pulumi.decodeObjectList(value, GkeNodePoolTargetResponse.fromMap),
      ),
    );
  }
}
