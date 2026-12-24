// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_autonomous_vm_clusters_cloud_autonomous_vm_cluster.dart';

/// Result data returned by getCloudAutonomousVmClusters.
class const GetCloudAutonomousVmClustersResult({
  /// List of Cloud Autonomous VM Clusters. The list going to contain basic information about the cloud autonomous VM clusters.
  final List<GetCloudAutonomousVmClustersCloudAutonomousVmCluster>?
  cloudAutonomousVmClusters,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAutonomousVmClusters': ?switch (cloudAutonomousVmClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudAutonomousVmClustersCloudAutonomousVmCluster,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAutonomousVmClusters: pulumi.decodeOptional(
        map['cloudAutonomousVmClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudAutonomousVmClustersCloudAutonomousVmCluster.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
