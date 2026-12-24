// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config.dart';
import 'cluster_default_storage_type.dart';
import 'encryption_config.dart';

/// {@template pulumi_bigtableadmin_v2_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_bigtableadmin_v2_cluster_args_doc}
class const ClusterArgs({
  /// Configuration for this cluster.
  final pulumi.Input<ClusterConfig?>? clusterConfig,

  /// Required. The ID to be used when referring to the new cluster within its instance, e.g., just `mycluster` rather than `projects/myproject/instances/myinstance/clusters/mycluster`.
  required final pulumi.Input<String> clusterId,

  /// Immutable. The type of storage used by this cluster to serve its parent instance's tables, unless explicitly overridden.
  final pulumi.Input<ClusterDefaultStorageType?>? defaultStorageType,

  /// Immutable. The encryption configuration for CMEK-protected clusters.
  final pulumi.Input<EncryptionConfig?>? encryptionConfig,
  required final pulumi.Input<String> instanceId,

  /// Immutable. The location where this cluster's nodes and storage reside. For best performance, clients should be located as close as possible to this cluster. Currently only zones are supported, so values should be of the form `projects/{project}/locations/{zone}`.
  final pulumi.Input<String?>? location,

  /// The unique name of the cluster. Values are of the form `projects/{project}/instances/{instance}/clusters/a-z*`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The number of nodes in the cluster. If no value is set, Cloud Bigtable automatically allocates nodes based on your data footprint and optimized for 50% storage utilization.
  final pulumi.Input<int?>? serveNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfig,
            Map<String, dynamic>
          >(clusterConfig, (value) => value.toMap()),
      'clusterId': clusterId,
      'defaultStorageType':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterDefaultStorageType,
            String
          >(defaultStorageType, (value) => value.wireValue),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'instanceId': instanceId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serveNodes': ?serveNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterConfig: pulumi.decodeOptionalObjectInput(
        map['clusterConfig'],
        ClusterConfig.fromMap,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      defaultStorageType: pulumi.decodeEnumOptionalInput(
        map['defaultStorageType'],
        ClusterDefaultStorageType.fromValue,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfig.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serveNodes: pulumi.decodeOptionalInput(
        map['serveNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
