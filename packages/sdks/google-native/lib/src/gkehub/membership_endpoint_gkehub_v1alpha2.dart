// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_cluster_gkehub_v1alpha2.dart';
import 'edge_cluster_gkehub_v1alpha2.dart';
import 'gke_cluster_gkehub_v1alpha2.dart';
import 'kubernetes_resource_gkehub_v1alpha2.dart';
import 'multi_cloud_cluster_gkehub_v1alpha2.dart';
import 'on_prem_cluster_gkehub_v1alpha2.dart';

/// MembershipEndpoint contains information needed to contact a Kubernetes API, endpoint and any additional Kubernetes metadata.
class const MembershipEndpointGkehubV1alpha2({
  /// Optional. Specific information for a GDC Edge Appliance cluster.
  final pulumi.Input<ApplianceClusterGkehubV1alpha2?>? applianceCluster,

  /// Optional. Specific information for a Google Edge cluster.
  final pulumi.Input<EdgeClusterGkehubV1alpha2?>? edgeCluster,

  /// Optional. Specific information for a GKE-on-GCP cluster.
  final pulumi.Input<GkeClusterGkehubV1alpha2?>? gkeCluster,

  /// Optional. The in-cluster Kubernetes Resources that should be applied for a correctly registered cluster, in the steady state. These resources: * Ensure that the cluster is exclusively registered to one and only one Hub Membership. * Propagate Workload Pool Information available in the Membership Authority field. * Ensure proper initial configuration of default Hub Features.
  final pulumi.Input<KubernetesResourceGkehubV1alpha2?>? kubernetesResource,

  /// Optional. Specific information for a GKE Multi-Cloud cluster.
  final pulumi.Input<MultiCloudClusterGkehubV1alpha2?>? multiCloudCluster,

  /// Optional. Specific information for a GKE On-Prem cluster. An onprem user-cluster who has no resourceLink is not allowed to use this field, it should have a nil "type" instead.
  final pulumi.Input<OnPremClusterGkehubV1alpha2?>? onPremCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ApplianceClusterGkehubV1alpha2,
            Map<String, dynamic>
          >(applianceCluster, (value) => value.toMap()),
      'edgeCluster':
          ?pulumi.Input.mapOptionalInputValue<
            EdgeClusterGkehubV1alpha2,
            Map<String, dynamic>
          >(edgeCluster, (value) => value.toMap()),
      'gkeCluster':
          ?pulumi.Input.mapOptionalInputValue<
            GkeClusterGkehubV1alpha2,
            Map<String, dynamic>
          >(gkeCluster, (value) => value.toMap()),
      'kubernetesResource':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesResourceGkehubV1alpha2,
            Map<String, dynamic>
          >(kubernetesResource, (value) => value.toMap()),
      'multiCloudCluster':
          ?pulumi.Input.mapOptionalInputValue<
            MultiCloudClusterGkehubV1alpha2,
            Map<String, dynamic>
          >(multiCloudCluster, (value) => value.toMap()),
      'onPremCluster':
          ?pulumi.Input.mapOptionalInputValue<
            OnPremClusterGkehubV1alpha2,
            Map<String, dynamic>
          >(onPremCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceCluster: pulumi.decodeOptionalObjectInput(
        map['applianceCluster'],
        ApplianceClusterGkehubV1alpha2.fromMap,
      ),
      edgeCluster: pulumi.decodeOptionalObjectInput(
        map['edgeCluster'],
        EdgeClusterGkehubV1alpha2.fromMap,
      ),
      gkeCluster: pulumi.decodeOptionalObjectInput(
        map['gkeCluster'],
        GkeClusterGkehubV1alpha2.fromMap,
      ),
      kubernetesResource: pulumi.decodeOptionalObjectInput(
        map['kubernetesResource'],
        KubernetesResourceGkehubV1alpha2.fromMap,
      ),
      multiCloudCluster: pulumi.decodeOptionalObjectInput(
        map['multiCloudCluster'],
        MultiCloudClusterGkehubV1alpha2.fromMap,
      ),
      onPremCluster: pulumi.decodeOptionalObjectInput(
        map['onPremCluster'],
        OnPremClusterGkehubV1alpha2.fromMap,
      ),
    );
  }
}
