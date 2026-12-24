// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OnPremCluster contains information specific to GKE On-Prem clusters.
class const OnPremClusterResponseGkehubV1alpha2({
  /// Immutable. Whether the cluster is an admin cluster.
  required final pulumi.Input<bool> adminCluster,

  /// If cluster_missing is set then it denotes that API(gkeonprem.googleapis.com) resource for this GKE On-Prem cluster no longer exists.
  required final pulumi.Input<bool> clusterMissing,

  /// Immutable. The on prem cluster's type.
  required final pulumi.Input<String> clusterType,

  /// Immutable. Self-link of the Google Cloud resource for the GKE On-Prem cluster. For example: //gkeonprem.googleapis.com/projects/my-project/locations/us-west1-a/vmwareClusters/my-cluster //gkeonprem.googleapis.com/projects/my-project/locations/us-west1-a/bareMetalClusters/my-cluster
  required final pulumi.Input<String> resourceLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminCluster': adminCluster,
      'clusterMissing': clusterMissing,
      'clusterType': clusterType,
      'resourceLink': resourceLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminCluster: pulumi.decodeInput(map['adminCluster'], pulumi.decodeBool),
      clusterMissing: pulumi.decodeInput(
        map['clusterMissing'],
        pulumi.decodeBool,
      ),
      clusterType: pulumi.decodeInput(map['clusterType'], pulumi.decodeString),
      resourceLink: pulumi.decodeInput(
        map['resourceLink'],
        pulumi.decodeString,
      ),
    );
  }
}
