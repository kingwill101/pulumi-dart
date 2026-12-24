// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GkeCluster contains information specific to GKE clusters.
class const GkeClusterResponseGkehubV1alpha2({
  /// If cluster_missing is set then it denotes that the GKE cluster no longer exists in the GKE Control Plane.
  required final pulumi.Input<bool> clusterMissing,

  /// Immutable. Self-link of the Google Cloud resource for the GKE cluster. For example: //container.googleapis.com/projects/my-project/locations/us-west1-a/clusters/my-cluster Zonal clusters are also supported.
  required final pulumi.Input<String> resourceLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterMissing': clusterMissing,
      'resourceLink': resourceLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterMissing: pulumi.decodeInput(
        map['clusterMissing'],
        pulumi.decodeBool,
      ),
      resourceLink: pulumi.decodeInput(
        map['resourceLink'],
        pulumi.decodeString,
      ),
    );
  }
}
