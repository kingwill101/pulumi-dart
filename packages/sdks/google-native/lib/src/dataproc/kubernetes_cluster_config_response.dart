// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_cluster_config_response.dart';
import 'kubernetes_software_config_response.dart';

/// The configuration for running the Dataproc cluster on Kubernetes.
class const KubernetesClusterConfigResponse({
  /// The configuration for running the Dataproc cluster on GKE.
  required final pulumi.Input<GkeClusterConfigResponse> gkeClusterConfig,

  /// Optional. A namespace within the Kubernetes cluster to deploy into. If this namespace does not exist, it is created. If it exists, Dataproc verifies that another Dataproc VirtualCluster is not installed into it. If not specified, the name of the Dataproc Cluster is used.
  required final pulumi.Input<String> kubernetesNamespace,

  /// Optional. The software configuration for this Dataproc cluster running on Kubernetes.
  required final pulumi.Input<KubernetesSoftwareConfigResponse>
  kubernetesSoftwareConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusterConfig':
          pulumi.Input.mapInputValue<
            GkeClusterConfigResponse,
            Map<String, dynamic>
          >(gkeClusterConfig, (value) => value.toMap()),
      'kubernetesNamespace': kubernetesNamespace,
      'kubernetesSoftwareConfig':
          pulumi.Input.mapInputValue<
            KubernetesSoftwareConfigResponse,
            Map<String, dynamic>
          >(kubernetesSoftwareConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusterConfig: pulumi.decodeObjectInput(
        map['gkeClusterConfig'],
        GkeClusterConfigResponse.fromMap,
      ),
      kubernetesNamespace: pulumi.decodeInput(
        map['kubernetesNamespace'],
        pulumi.decodeString,
      ),
      kubernetesSoftwareConfig: pulumi.decodeObjectInput(
        map['kubernetesSoftwareConfig'],
        KubernetesSoftwareConfigResponse.fromMap,
      ),
    );
  }
}
