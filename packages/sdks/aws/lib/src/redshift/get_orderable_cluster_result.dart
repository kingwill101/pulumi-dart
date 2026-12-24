// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrderableCluster.
class const GetOrderableClusterResult({
  /// List of Availability Zone names where the Redshift Cluster is available.
  final List<String>? availabilityZones,
  final String? clusterType,
  final String? clusterVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? nodeType,
  final List<String>? preferredNodeTypes,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'clusterType': ?clusterType,
      'clusterVersion': ?clusterVersion,
      'id': ?id,
      'nodeType': ?nodeType,
      'preferredNodeTypes': ?preferredNodeTypes,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersion: pulumi.decodeOptional(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      preferredNodeTypes: pulumi.decodeOptional(
        map['preferredNodeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
