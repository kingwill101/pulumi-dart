// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_cluster_response_gkehub_v1beta.dart';
import 'edge_cluster_response_gkehub_v1beta.dart';
import 'gke_cluster_response_gkehub_v1beta.dart';
import 'kubernetes_metadata_response_gkehub_v1beta.dart';
import 'kubernetes_resource_response_gkehub_v1beta.dart';
import 'multi_cloud_cluster_response_gkehub_v1beta.dart';
import 'on_prem_cluster_response_gkehub_v1beta.dart';

/// MembershipEndpoint contains information needed to contact a Kubernetes API, endpoint and any additional Kubernetes metadata.
class const MembershipEndpointResponseGkehubV1beta({
  /// Optional. Specific information for a GDC Edge Appliance cluster.
  required final pulumi.Input<ApplianceClusterResponseGkehubV1beta>
  applianceCluster,

  /// Optional. Specific information for a Google Edge cluster.
  required final pulumi.Input<EdgeClusterResponseGkehubV1beta> edgeCluster,

  /// Optional. Specific information for a GKE-on-GCP cluster.
  required final pulumi.Input<GkeClusterResponseGkehubV1beta> gkeCluster,

  /// Whether the lifecycle of this membership is managed by a google cluster platform service.
  required final pulumi.Input<bool> googleManaged,

  /// Useful Kubernetes-specific metadata.
  required final pulumi.Input<KubernetesMetadataResponseGkehubV1beta>
  kubernetesMetadata,

  /// Optional. The in-cluster Kubernetes Resources that should be applied for a correctly registered cluster, in the steady state. These resources: * Ensure that the cluster is exclusively registered to one and only one Hub Membership. * Propagate Workload Pool Information available in the Membership Authority field. * Ensure proper initial configuration of default Hub Features.
  required final pulumi.Input<KubernetesResourceResponseGkehubV1beta>
  kubernetesResource,

  /// Optional. Specific information for a GKE Multi-Cloud cluster.
  required final pulumi.Input<MultiCloudClusterResponseGkehubV1beta>
  multiCloudCluster,

  /// Optional. Specific information for a GKE On-Prem cluster. An onprem user-cluster who has no resourceLink is not allowed to use this field, it should have a nil "type" instead.
  required final pulumi.Input<OnPremClusterResponseGkehubV1beta> onPremCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceCluster':
          pulumi.Input.mapInputValue<
            ApplianceClusterResponseGkehubV1beta,
            Map<String, dynamic>
          >(applianceCluster, (value) => value.toMap()),
      'edgeCluster':
          pulumi.Input.mapInputValue<
            EdgeClusterResponseGkehubV1beta,
            Map<String, dynamic>
          >(edgeCluster, (value) => value.toMap()),
      'gkeCluster':
          pulumi.Input.mapInputValue<
            GkeClusterResponseGkehubV1beta,
            Map<String, dynamic>
          >(gkeCluster, (value) => value.toMap()),
      'googleManaged': googleManaged,
      'kubernetesMetadata':
          pulumi.Input.mapInputValue<
            KubernetesMetadataResponseGkehubV1beta,
            Map<String, dynamic>
          >(kubernetesMetadata, (value) => value.toMap()),
      'kubernetesResource':
          pulumi.Input.mapInputValue<
            KubernetesResourceResponseGkehubV1beta,
            Map<String, dynamic>
          >(kubernetesResource, (value) => value.toMap()),
      'multiCloudCluster':
          pulumi.Input.mapInputValue<
            MultiCloudClusterResponseGkehubV1beta,
            Map<String, dynamic>
          >(multiCloudCluster, (value) => value.toMap()),
      'onPremCluster':
          pulumi.Input.mapInputValue<
            OnPremClusterResponseGkehubV1beta,
            Map<String, dynamic>
          >(onPremCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceCluster: pulumi.decodeObjectInput(
        map['applianceCluster'],
        ApplianceClusterResponseGkehubV1beta.fromMap,
      ),
      edgeCluster: pulumi.decodeObjectInput(
        map['edgeCluster'],
        EdgeClusterResponseGkehubV1beta.fromMap,
      ),
      gkeCluster: pulumi.decodeObjectInput(
        map['gkeCluster'],
        GkeClusterResponseGkehubV1beta.fromMap,
      ),
      googleManaged: pulumi.decodeInput(
        map['googleManaged'],
        pulumi.decodeBool,
      ),
      kubernetesMetadata: pulumi.decodeObjectInput(
        map['kubernetesMetadata'],
        KubernetesMetadataResponseGkehubV1beta.fromMap,
      ),
      kubernetesResource: pulumi.decodeObjectInput(
        map['kubernetesResource'],
        KubernetesResourceResponseGkehubV1beta.fromMap,
      ),
      multiCloudCluster: pulumi.decodeObjectInput(
        map['multiCloudCluster'],
        MultiCloudClusterResponseGkehubV1beta.fromMap,
      ),
      onPremCluster: pulumi.decodeObjectInput(
        map['onPremCluster'],
        OnPremClusterResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
