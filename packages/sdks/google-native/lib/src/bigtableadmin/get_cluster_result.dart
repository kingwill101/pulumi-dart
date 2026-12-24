// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config_response.dart';
import 'encryption_config_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Configuration for this cluster.
  final ClusterConfigResponse? clusterConfig,

  /// Immutable. The type of storage used by this cluster to serve its parent instance's tables, unless explicitly overridden.
  final String? defaultStorageType,

  /// Immutable. The encryption configuration for CMEK-protected clusters.
  final EncryptionConfigResponse? encryptionConfig,

  /// Immutable. The location where this cluster's nodes and storage reside. For best performance, clients should be located as close as possible to this cluster. Currently only zones are supported, so values should be of the form `projects/{project}/locations/{zone}`.
  final String? location,

  /// The unique name of the cluster. Values are of the form `projects/{project}/instances/{instance}/clusters/a-z*`.
  final String? name,

  /// The number of nodes in the cluster. If no value is set, Cloud Bigtable automatically allocates nodes based on your data footprint and optimized for 50% storage utilization.
  final int? serveNodes,

  /// The current state of the cluster.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterConfig': ?clusterConfig?.toMap(),
      'defaultStorageType': ?defaultStorageType,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'location': ?location,
      'name': ?name,
      'serveNodes': ?serveNodes,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterConfig: pulumi.decodeNullableObject(
        map['clusterConfig'],
        ClusterConfigResponse.fromMap,
      ),
      defaultStorageType: pulumi.decodeOptional(
        map['defaultStorageType'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serveNodes: pulumi.decodeOptional(map['serveNodes'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
