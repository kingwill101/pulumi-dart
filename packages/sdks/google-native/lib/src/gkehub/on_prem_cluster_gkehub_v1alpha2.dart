// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'on_prem_cluster_cluster_type_gkehub_v1alpha2.dart';

/// OnPremCluster contains information specific to GKE On-Prem clusters.
class const OnPremClusterGkehubV1alpha2({
  /// Immutable. Whether the cluster is an admin cluster.
  final pulumi.Input<bool?>? adminCluster,

  /// Immutable. The on prem cluster's type.
  final pulumi.Input<OnPremClusterClusterTypeGkehubV1alpha2?>? clusterType,

  /// Immutable. Self-link of the Google Cloud resource for the GKE On-Prem cluster. For example: //gkeonprem.googleapis.com/projects/my-project/locations/us-west1-a/vmwareClusters/my-cluster //gkeonprem.googleapis.com/projects/my-project/locations/us-west1-a/bareMetalClusters/my-cluster
  final pulumi.Input<String?>? resourceLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminCluster': ?adminCluster,
      'clusterType':
          ?pulumi.Input.mapOptionalInputValue<
            OnPremClusterClusterTypeGkehubV1alpha2,
            String
          >(clusterType, (value) => value.wireValue),
      'resourceLink': ?resourceLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminCluster: pulumi.decodeOptionalInput(
        map['adminCluster'],
        pulumi.decodeBool,
      ),
      clusterType: pulumi.decodeEnumOptionalInput(
        map['clusterType'],
        OnPremClusterClusterTypeGkehubV1alpha2.fromValue,
      ),
      resourceLink: pulumi.decodeOptionalInput(
        map['resourceLink'],
        pulumi.decodeString,
      ),
    );
  }
}
