// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_replication_group_log_delivery_configuration.dart';
import 'get_replication_group_node_group_configuration.dart';

/// Result data returned by getReplicationGroup.
class const GetReplicationGroupResult({
  /// ARN of the created ElastiCache Replication Group.
  final String? arn,

  /// Whether an AuthToken (password) is enabled.
  final bool? authTokenEnabled,

  /// Whether a read-only replica will be automatically promoted to read/write primary if the existing primary fails.
  final bool? automaticFailoverEnabled,

  /// Whether cluster mode is enabled or disabled.
  final String? clusterMode,

  /// Configuration endpoint address to allow host discovery.
  final String? configurationEndpointAddress,

  /// Description of the replication group.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Redis [SLOWLOG](https://redis.io/commands/slowlog) or Redis [Engine Log](https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/Log_Delivery.html#Log_contents-engine-log) delivery settings.
  final List<GetReplicationGroupLogDeliveryConfiguration>?
  logDeliveryConfigurations,

  /// Identifiers of all the nodes that are part of this replication group.
  final List<String>? memberClusters,

  /// Whether Multi-AZ Support is enabled for the replication group.
  final bool? multiAzEnabled,

  /// Configuration of the node groups (shards). See below.
  final List<GetReplicationGroupNodeGroupConfiguration>?
  nodeGroupConfigurations,

  /// Cluster node type.
  final String? nodeType,

  /// Number of cache clusters that the replication group has.
  final int? numCacheClusters,

  /// Number of node groups (shards) for the replication group.
  final int? numNodeGroups,

  /// Port number on which the configuration endpoint will accept connections.
  final int? port,

  /// Endpoint of the primary node in this node group (shard).
  final String? primaryEndpointAddress,

  /// Endpoint of the reader node in this node group (shard).
  final String? readerEndpointAddress,
  final String? region,

  /// Number of replica nodes in each node group.
  final int? replicasPerNodeGroup,
  final String? replicationGroupId,

  /// Number of days for which ElastiCache retains automatic cache cluster snapshots before deleting them.
  final int? snapshotRetentionLimit,

  /// Daily time range (in UTC) during which ElastiCache begins taking a daily snapshot of your node group (shard).
  final String? snapshotWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authTokenEnabled': ?authTokenEnabled,
      'automaticFailoverEnabled': ?automaticFailoverEnabled,
      'clusterMode': ?clusterMode,
      'configurationEndpointAddress': ?configurationEndpointAddress,
      'description': ?description,
      'id': ?id,
      'logDeliveryConfigurations': ?switch (logDeliveryConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationGroupLogDeliveryConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memberClusters': ?memberClusters,
      'multiAzEnabled': ?multiAzEnabled,
      'nodeGroupConfigurations': ?switch (nodeGroupConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationGroupNodeGroupConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeType': ?nodeType,
      'numCacheClusters': ?numCacheClusters,
      'numNodeGroups': ?numNodeGroups,
      'port': ?port,
      'primaryEndpointAddress': ?primaryEndpointAddress,
      'readerEndpointAddress': ?readerEndpointAddress,
      'region': ?region,
      'replicasPerNodeGroup': ?replicasPerNodeGroup,
      'replicationGroupId': ?replicationGroupId,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'snapshotWindow': ?snapshotWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authTokenEnabled: pulumi.decodeOptional(
        map['authTokenEnabled'],
        pulumi.decodeBool,
      ),
      automaticFailoverEnabled: pulumi.decodeOptional(
        map['automaticFailoverEnabled'],
        pulumi.decodeBool,
      ),
      clusterMode: pulumi.decodeOptional(
        map['clusterMode'],
        pulumi.decodeString,
      ),
      configurationEndpointAddress: pulumi.decodeOptional(
        map['configurationEndpointAddress'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logDeliveryConfigurations: pulumi.decodeOptional(
        map['logDeliveryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReplicationGroupLogDeliveryConfiguration.fromMap,
        ),
      ),
      memberClusters: pulumi.decodeOptional(
        map['memberClusters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiAzEnabled: pulumi.decodeOptional(
        map['multiAzEnabled'],
        pulumi.decodeBool,
      ),
      nodeGroupConfigurations: pulumi.decodeOptional(
        map['nodeGroupConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReplicationGroupNodeGroupConfiguration.fromMap,
        ),
      ),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      numCacheClusters: pulumi.decodeOptional(
        map['numCacheClusters'],
        pulumi.decodeInt,
      ),
      numNodeGroups: pulumi.decodeOptional(
        map['numNodeGroups'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      primaryEndpointAddress: pulumi.decodeOptional(
        map['primaryEndpointAddress'],
        pulumi.decodeString,
      ),
      readerEndpointAddress: pulumi.decodeOptional(
        map['readerEndpointAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicasPerNodeGroup: pulumi.decodeOptional(
        map['replicasPerNodeGroup'],
        pulumi.decodeInt,
      ),
      replicationGroupId: pulumi.decodeOptional(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
      snapshotRetentionLimit: pulumi.decodeOptional(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeOptional(
        map['snapshotWindow'],
        pulumi.decodeString,
      ),
    );
  }
}
