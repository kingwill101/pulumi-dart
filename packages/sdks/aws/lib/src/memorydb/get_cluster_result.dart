// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_endpoint.dart';
import 'get_cluster_shard.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Name of the Access Control List associated with the cluster.
  final String? aclName,

  /// ARN of the cluster.
  final String? arn,

  /// True when the cluster allows automatic minor version upgrades.
  final bool? autoMinorVersionUpgrade,
  final List<GetClusterClusterEndpoint>? clusterEndpoints,

  /// True when data tiering is enabled.
  final bool? dataTiering,

  /// Description for the cluster.
  final String? description,

  /// Engine that will run on cluster nodes.
  final String? engine,

  /// Patch version number of the engine used by the cluster.
  final String? enginePatchVersion,

  /// Version number of the engine used by the cluster.
  final String? engineVersion,

  /// Name of the final cluster snapshot to be created when this resource is deleted. If omitted, no final snapshot will be made.
  final String? finalSnapshotName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Mechanism that the cluster uses to discover IP addresses.
  final String? ipDiscovery,

  /// ARN of the KMS key used to encrypt the cluster at rest.
  final String? kmsKeyArn,

  /// Weekly time range during which maintenance on the cluster is performed. Specify as a range in the format `ddd:hh24:mi-ddd:hh24:mi` (24H Clock UTC). Example: `sun:23:00-mon:01:30`.
  final String? maintenanceWindow,

  /// Name of this node.
  final String? name,

  /// IP address type for the cluster.
  final String? networkType,

  /// Compute and memory capacity of the nodes in the cluster.
  final String? nodeType,

  /// Number of replicas to apply to each shard.
  final int? numReplicasPerShard,

  /// Number of shards in the cluster.
  final int? numShards,

  /// Name of the parameter group associated with the cluster.
  final String? parameterGroupName,

  /// Port number that this node is listening on.
  final int? port,
  final String? region,

  /// Set of VPC Security Group ID-s associated with this cluster.
  final List<String>? securityGroupIds,

  /// Set of shards in this cluster.
  final List<GetClusterShard>? shards,

  /// Number of days for which MemoryDB retains automatic snapshots before deleting them. When set to `0`, automatic backups are disabled.
  final int? snapshotRetentionLimit,

  /// Daily time range (in UTC) during which MemoryDB begins taking a daily snapshot of your shard. Example: `05:00-09:00`.
  final String? snapshotWindow,

  /// ARN of the SNS topic to which cluster notifications are sent.
  final String? snsTopicArn,

  /// Name of the subnet group used for the cluster.
  final String? subnetGroupName,

  /// Map of tags assigned to the cluster.
  final Map<String, String>? tags,

  /// When true, in-transit encryption is enabled for the cluster.
  final bool? tlsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclName': ?aclName,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'clusterEndpoints': ?switch (clusterEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterClusterEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataTiering': ?dataTiering,
      'description': ?description,
      'engine': ?engine,
      'enginePatchVersion': ?enginePatchVersion,
      'engineVersion': ?engineVersion,
      'finalSnapshotName': ?finalSnapshotName,
      'id': ?id,
      'ipDiscovery': ?ipDiscovery,
      'kmsKeyArn': ?kmsKeyArn,
      'maintenanceWindow': ?maintenanceWindow,
      'name': ?name,
      'networkType': ?networkType,
      'nodeType': ?nodeType,
      'numReplicasPerShard': ?numReplicasPerShard,
      'numShards': ?numShards,
      'parameterGroupName': ?parameterGroupName,
      'port': ?port,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'shards': ?switch (shards) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterShard, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'snapshotWindow': ?snapshotWindow,
      'snsTopicArn': ?snsTopicArn,
      'subnetGroupName': ?subnetGroupName,
      'tags': ?tags,
      'tlsEnabled': ?tlsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclName: pulumi.decodeOptional(map['aclName'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoMinorVersionUpgrade: pulumi.decodeOptional(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      clusterEndpoints: pulumi.decodeOptional(
        map['clusterEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterClusterEndpoint.fromMap),
      ),
      dataTiering: pulumi.decodeOptional(map['dataTiering'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      enginePatchVersion: pulumi.decodeOptional(
        map['enginePatchVersion'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      finalSnapshotName: pulumi.decodeOptional(
        map['finalSnapshotName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipDiscovery: pulumi.decodeOptional(
        map['ipDiscovery'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeOptional(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      numReplicasPerShard: pulumi.decodeOptional(
        map['numReplicasPerShard'],
        pulumi.decodeInt,
      ),
      numShards: pulumi.decodeOptional(map['numShards'], pulumi.decodeInt),
      parameterGroupName: pulumi.decodeOptional(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shards: pulumi.decodeOptional(
        map['shards'],
        (value) => pulumi.decodeObjectList(value, GetClusterShard.fromMap),
      ),
      snapshotRetentionLimit: pulumi.decodeOptional(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeOptional(
        map['snapshotWindow'],
        pulumi.decodeString,
      ),
      snsTopicArn: pulumi.decodeOptional(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeOptional(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsEnabled: pulumi.decodeOptional(map['tlsEnabled'], pulumi.decodeBool),
    );
  }
}
