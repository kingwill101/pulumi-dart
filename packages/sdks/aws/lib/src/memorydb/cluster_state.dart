// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_endpoint.dart';
import 'cluster_shard.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// Name of the Access Control List to associate with the cluster.
  final pulumi.Input<String?>? aclName,

  /// ARN of the cluster.
  final pulumi.Input<String?>? arn,

  /// When set to `true`, the cluster will automatically receive minor engine version upgrades after launch. Defaults to `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,
  final pulumi.Input<List<ClusterClusterEndpoint>?>? clusterEndpoints,

  /// Enables data tiering. This option is not supported by all instance types. For more information, see [Data tiering](https://docs.aws.amazon.com/memorydb/latest/devguide/data-tiering.html).
  final pulumi.Input<bool?>? dataTiering,

  /// Description for the cluster. Defaults to `"Managed by Pulumi"`.
  final pulumi.Input<String?>? description,

  /// Engine that will run on your nodes. Supported values are `redis` and `valkey`.
  final pulumi.Input<String?>? engine,

  /// Patch version number of the engine used by the cluster.
  final pulumi.Input<String?>? enginePatchVersion,

  /// Version number of the engine to be used for the cluster. Downgrades are not supported.
  final pulumi.Input<String?>? engineVersion,

  /// Name of the final cluster snapshot to be created when this resource is deleted. If omitted, no final snapshot will be made.
  final pulumi.Input<String?>? finalSnapshotName,

  /// Mechanism that the cluster uses to discover IP addresses. Valid values are `ipv4` and `ipv6`. Defaults to `ipv4`. To specify `ipv6`, `networkType` must be `ipv6` or `dualStack`.
  final pulumi.Input<String?>? ipDiscovery,

  /// ARN of the KMS key used to encrypt the cluster at rest.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Weekly time range during which maintenance on the cluster is performed. Specify as a range in the format `ddd:hh24:mi-ddd:hh24:mi` (24H Clock UTC). The minimum maintenance window is a 60 minute period. Example: `sun:23:00-mon:01:30`.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Multi region cluster identifier specified on `aws.memorydb.MultiRegionCluster`.
  final pulumi.Input<String?>? multiRegionClusterName,

  /// Name of the cluster. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// IP address type for the cluster. Valid values are `ipv4`, `ipv6` and `dualStack`. Defaults to `ipv4`.
  final pulumi.Input<String?>? networkType,

  /// Compute and memory capacity of the nodes in the cluster. See AWS documentation on [supported node types](https://docs.aws.amazon.com/memorydb/latest/devguide/nodes.supportedtypes.html) as well as [vertical scaling](https://docs.aws.amazon.com/memorydb/latest/devguide/cluster-vertical-scaling.html).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? nodeType,

  /// Number of replicas to apply to each shard, up to a maximum of 5. Defaults to `1` (i.e. 2 nodes per shard).
  final pulumi.Input<int?>? numReplicasPerShard,

  /// Number of shards in the cluster. Defaults to `1`.
  final pulumi.Input<int?>? numShards,

  /// Name of the parameter group associated with the cluster.
  final pulumi.Input<String?>? parameterGroupName,

  /// Port number on which each of the nodes accepts connections. Defaults to `6379`.
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of VPC Security Group ID-s to associate with this cluster.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Set of shards in this cluster.
  final pulumi.Input<List<ClusterShard>?>? shards,

  /// List of ARN-s that uniquely identify RDB snapshot files stored in S3. The snapshot files will be used to populate the new cluster. Object names in the ARN-s cannot contain any commas.
  final pulumi.Input<List<String>?>? snapshotArns,

  /// Name of a snapshot from which to restore data into the new cluster.
  final pulumi.Input<String?>? snapshotName,

  /// Number of days for which MemoryDB retains automatic snapshots before deleting them. When set to `0`, automatic backups are disabled. Defaults to `0`.
  final pulumi.Input<int?>? snapshotRetentionLimit,

  /// Daily time range (in UTC) during which MemoryDB begins taking a daily snapshot of your shard. Example: `05:00-09:00`.
  final pulumi.Input<String?>? snapshotWindow,

  /// ARN of the SNS topic to which cluster notifications are sent.
  final pulumi.Input<String?>? snsTopicArn,

  /// Name of the subnet group to be used for the cluster. Defaults to a subnet group consisting of default VPC subnets.
  final pulumi.Input<String?>? subnetGroupName,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether to enable in-transit encryption on the cluster. When set to `false`, the `aclName` must be `open-access`. Defaults to `true`.
  final pulumi.Input<bool?>? tlsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclName': ?aclName,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'clusterEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterEndpoint>,
            List<Map<String, dynamic>>
          >(
            clusterEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataTiering': ?dataTiering,
      'description': ?description,
      'engine': ?engine,
      'enginePatchVersion': ?enginePatchVersion,
      'engineVersion': ?engineVersion,
      'finalSnapshotName': ?finalSnapshotName,
      'ipDiscovery': ?ipDiscovery,
      'kmsKeyArn': ?kmsKeyArn,
      'maintenanceWindow': ?maintenanceWindow,
      'multiRegionClusterName': ?multiRegionClusterName,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'networkType': ?networkType,
      'nodeType': ?nodeType,
      'numReplicasPerShard': ?numReplicasPerShard,
      'numShards': ?numShards,
      'parameterGroupName': ?parameterGroupName,
      'port': ?port,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'shards':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterShard>,
            List<Map<String, dynamic>>
          >(
            shards,
            (value) =>
                pulumi.Input.encodeList<ClusterShard, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'snapshotArns': ?snapshotArns,
      'snapshotName': ?snapshotName,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'snapshotWindow': ?snapshotWindow,
      'snsTopicArn': ?snsTopicArn,
      'subnetGroupName': ?subnetGroupName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tlsEnabled': ?tlsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclName: pulumi.decodeOptionalInput(map['aclName'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      clusterEndpoints: pulumi.decodeOptionalInput(
        map['clusterEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterClusterEndpoint.fromMap),
      ),
      dataTiering: pulumi.decodeOptionalInput(
        map['dataTiering'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      enginePatchVersion: pulumi.decodeOptionalInput(
        map['enginePatchVersion'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      finalSnapshotName: pulumi.decodeOptionalInput(
        map['finalSnapshotName'],
        pulumi.decodeString,
      ),
      ipDiscovery: pulumi.decodeOptionalInput(
        map['ipDiscovery'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      multiRegionClusterName: pulumi.decodeOptionalInput(
        map['multiRegionClusterName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      numReplicasPerShard: pulumi.decodeOptionalInput(
        map['numReplicasPerShard'],
        pulumi.decodeInt,
      ),
      numShards: pulumi.decodeOptionalInput(map['numShards'], pulumi.decodeInt),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shards: pulumi.decodeOptionalInput(
        map['shards'],
        (value) => pulumi.decodeObjectList(value, ClusterShard.fromMap),
      ),
      snapshotArns: pulumi.decodeOptionalInput(
        map['snapshotArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotName: pulumi.decodeOptionalInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
      snapshotRetentionLimit: pulumi.decodeOptionalInput(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeOptionalInput(
        map['snapshotWindow'],
        pulumi.decodeString,
      ),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeOptionalInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsEnabled: pulumi.decodeOptionalInput(
        map['tlsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
