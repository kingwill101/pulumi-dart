// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_certificate.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The list of cluster certificates.
  final List<GetClusterClusterCertificate>? clusterCertificates,
  final String? clusterId,
  final String? clusterState,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// ID of the security group associated with the CloudHSM cluster.
  final String? securityGroupId,

  /// IDs of subnets in which cluster operates.
  final List<String>? subnetIds,

  /// ID of the VPC that the CloudHSM cluster resides in.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterCertificates': ?switch (clusterCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterClusterCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterId': ?clusterId,
      'clusterState': ?clusterState,
      'id': ?id,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'subnetIds': ?subnetIds,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterCertificates: pulumi.decodeOptional(
        map['clusterCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterCertificate.fromMap,
        ),
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      clusterState: pulumi.decodeOptional(
        map['clusterState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptional(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
