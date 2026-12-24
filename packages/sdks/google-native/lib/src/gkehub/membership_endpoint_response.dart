// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_cluster_response.dart';
import 'edge_cluster_response.dart';
import 'gke_cluster_response.dart';
import 'kubernetes_metadata_response.dart';
import 'kubernetes_resource_response.dart';
import 'multi_cloud_cluster_response.dart';
import 'on_prem_cluster_response.dart';

/// MembershipEndpoint contains information needed to contact a Kubernetes API, endpoint and any additional Kubernetes metadata.
class const MembershipEndpointResponse({
  /// Optional. Specific information for a GDC Edge Appliance cluster.
  required final pulumi.Input<ApplianceClusterResponse> applianceCluster,

  /// Optional. Specific information for a Google Edge cluster.
  required final pulumi.Input<EdgeClusterResponse> edgeCluster,

  /// Optional. Specific information for a GKE-on-GCP cluster.
  required final pulumi.Input<GkeClusterResponse> gkeCluster,

  /// Whether the lifecycle of this membership is managed by a google cluster platform service.
  required final pulumi.Input<bool> googleManaged,

  /// Useful Kubernetes-specific metadata.
  required final pulumi.Input<KubernetesMetadataResponse> kubernetesMetadata,

  /// Optional. The in-cluster Kubernetes Resources that should be applied for a correctly registered cluster, in the steady state. These resources: * Ensure that the cluster is exclusively registered to one and only one Hub Membership. * Propagate Workload Pool Information available in the Membership Authority field. * Ensure proper initial configuration of default Hub Features.
  required final pulumi.Input<KubernetesResourceResponse> kubernetesResource,

  /// Optional. Specific information for a GKE Multi-Cloud cluster.
  required final pulumi.Input<MultiCloudClusterResponse> multiCloudCluster,

  /// Optional. Specific information for a GKE On-Prem cluster. An onprem user-cluster who has no resourceLink is not allowed to use this field, it should have a nil "type" instead.
  required final pulumi.Input<OnPremClusterResponse> onPremCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceCluster':
          pulumi.Input.mapInputValue<
            ApplianceClusterResponse,
            Map<String, dynamic>
          >(applianceCluster, (value) => value.toMap()),
      'edgeCluster':
          pulumi.Input.mapInputValue<EdgeClusterResponse, Map<String, dynamic>>(
            edgeCluster,
            (value) => value.toMap(),
          ),
      'gkeCluster':
          pulumi.Input.mapInputValue<GkeClusterResponse, Map<String, dynamic>>(
            gkeCluster,
            (value) => value.toMap(),
          ),
      'googleManaged': googleManaged,
      'kubernetesMetadata':
          pulumi.Input.mapInputValue<
            KubernetesMetadataResponse,
            Map<String, dynamic>
          >(kubernetesMetadata, (value) => value.toMap()),
      'kubernetesResource':
          pulumi.Input.mapInputValue<
            KubernetesResourceResponse,
            Map<String, dynamic>
          >(kubernetesResource, (value) => value.toMap()),
      'multiCloudCluster':
          pulumi.Input.mapInputValue<
            MultiCloudClusterResponse,
            Map<String, dynamic>
          >(multiCloudCluster, (value) => value.toMap()),
      'onPremCluster':
          pulumi.Input.mapInputValue<
            OnPremClusterResponse,
            Map<String, dynamic>
          >(onPremCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceCluster: pulumi.decodeObjectInput(
        map['applianceCluster'],
        ApplianceClusterResponse.fromMap,
      ),
      edgeCluster: pulumi.decodeObjectInput(
        map['edgeCluster'],
        EdgeClusterResponse.fromMap,
      ),
      gkeCluster: pulumi.decodeObjectInput(
        map['gkeCluster'],
        GkeClusterResponse.fromMap,
      ),
      googleManaged: pulumi.decodeInput(
        map['googleManaged'],
        pulumi.decodeBool,
      ),
      kubernetesMetadata: pulumi.decodeObjectInput(
        map['kubernetesMetadata'],
        KubernetesMetadataResponse.fromMap,
      ),
      kubernetesResource: pulumi.decodeObjectInput(
        map['kubernetesResource'],
        KubernetesResourceResponse.fromMap,
      ),
      multiCloudCluster: pulumi.decodeObjectInput(
        map['multiCloudCluster'],
        MultiCloudClusterResponse.fromMap,
      ),
      onPremCluster: pulumi.decodeObjectInput(
        map['onPremCluster'],
        OnPremClusterResponse.fromMap,
      ),
    );
  }
}
