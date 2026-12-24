// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_clusters_cloud_vm_cluster.dart';

/// Result data returned by getCloudVmClusters.
class const GetCloudVmClustersResult({
  /// List of Cloud VM Clusters. It returns only basic information about the cloud VM clusters.
  final List<GetCloudVmClustersCloudVmCluster>? cloudVmClusters,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudVmClusters': ?switch (cloudVmClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClustersCloudVmCluster,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmClusters: pulumi.decodeOptional(
        map['cloudVmClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClustersCloudVmCluster.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
