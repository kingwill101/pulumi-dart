// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_clusters_cloud_vm_cluster.dart';

/// Result data returned by getCloudVmClusters.
class const GetCloudVmClustersResult({
  final List<GetCloudVmClustersCloudVmCluster>? cloudVmClusters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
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
      'id': ?id,
      'location': ?location,
      'project': ?project,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
