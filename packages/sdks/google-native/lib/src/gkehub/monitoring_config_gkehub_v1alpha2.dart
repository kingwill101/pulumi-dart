// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MonitoringConfig informs Fleet-based applications/services/UIs how the metrics for the underlying cluster is reported to cloud monitoring services. It can be set from empty to non-empty, but can't be mutated directly to prevent accidentally breaking the constinousty of metrics.
class const MonitoringConfigGkehubV1alpha2({
  /// Optional. Cluster name used to report metrics. For Anthos on VMWare/Baremetal/MultiCloud clusters, it would be in format {cluster_type}/{cluster_name}, e.g., "awsClusters/cluster_1".
  final pulumi.Input<String?>? cluster,

  /// Optional. For GKE and Multicloud clusters, this is the UUID of the cluster resource. For VMWare and Baremetal clusters, this is the kube-system UID.
  final pulumi.Input<String?>? clusterHash,

  /// Optional. Kubernetes system metrics, if available, are written to this prefix. This defaults to kubernetes.io for GKE, and kubernetes.io/anthos for Anthos eventually. Noted: Anthos MultiCloud will have kubernetes.io prefix today but will migration to be under kubernetes.io/anthos.
  final pulumi.Input<String?>? kubernetesMetricsPrefix,

  /// Optional. Location used to report Metrics
  final pulumi.Input<String?>? location,

  /// Optional. Project used to report Metrics
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': ?cluster,
      'clusterHash': ?clusterHash,
      'kubernetesMetricsPrefix': ?kubernetesMetricsPrefix,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      clusterHash: pulumi.decodeOptionalInput(
        map['clusterHash'],
        pulumi.decodeString,
      ),
      kubernetesMetricsPrefix: pulumi.decodeOptionalInput(
        map['kubernetesMetricsPrefix'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
