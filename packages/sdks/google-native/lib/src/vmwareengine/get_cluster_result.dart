// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stretched_cluster_config_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Creation time of this resource.
  final String? createTime,

  /// True if the cluster is a management cluster; false otherwise. There can only be one management cluster in a private cloud and it has to be the first one.
  final bool? management,

  /// The resource name of this cluster. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/us-central1-a/privateClouds/my-cloud/clusters/my-cluster`
  final String? name,

  /// The map of cluster node types in this cluster, where the key is canonical identifier of the node type (corresponds to the `NodeType`).
  final Map<String, String>? nodeTypeConfigs,

  /// State of the resource.
  final String? state,

  /// Optional. Configuration of a stretched cluster. Required for clusters that belong to a STRETCHED private cloud.
  final StretchedClusterConfigResponse? stretchedClusterConfig,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'management': ?management,
      'name': ?name,
      'nodeTypeConfigs': ?nodeTypeConfigs,
      'state': ?state,
      'stretchedClusterConfig': ?stretchedClusterConfig?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      management: pulumi.decodeOptional(map['management'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeTypeConfigs: pulumi.decodeOptional(
        map['nodeTypeConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stretchedClusterConfig: pulumi.decodeNullableObject(
        map['stretchedClusterConfig'],
        StretchedClusterConfigResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
