// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cache_node.dart';
import 'get_cluster_log_delivery_configuration.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  final String? arn,

  /// Availability Zone for the cache cluster.
  final String? availabilityZone,

  /// List of node objects including `id`, `address`, `port`, `availabilityZone` and `outpostArn`.
  /// Referenceable e.g., as `${data.aws_elasticache_cluster.bar.cache_nodes.0.address}`
  final List<GetClusterCacheNode>? cacheNodes,

  /// (Memcached only) DNS name of the cache cluster without the port appended.
  final String? clusterAddress,
  final String? clusterId,

  /// (Memcached only) Configuration endpoint to allow host discovery.
  final String? configurationEndpoint,

  /// Name of the cache engine.
  final String? engine,

  /// Version number of the cache engine.
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The IP version advertised in the discovery protocol.
  final String? ipDiscovery,

  /// Redis [SLOWLOG](https://redis.io/commands/slowlog) or Redis [Engine Log](https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/Log_Delivery.html#Log_contents-engine-log) delivery settings.
  final List<GetClusterLogDeliveryConfiguration>? logDeliveryConfigurations,

  /// Specifies the weekly time range for when maintenance
  /// on the cache cluster is performed.
  final String? maintenanceWindow,

  /// The IP versions for cache cluster connections.
  final String? networkType,

  /// The cluster node type.
  final String? nodeType,

  /// An ARN of an
  /// SNS topic that ElastiCache notifications get sent to.
  final String? notificationTopicArn,

  /// The number of cache nodes that the cache cluster has.
  final int? numCacheNodes,

  /// Name of the parameter group associated with this cache cluster.
  final String? parameterGroupName,

  /// The port number on which each of the cache nodes will
  /// accept connections.
  final int? port,

  /// The outpost ARN in which the cache cluster was created if created in outpost.
  final String? preferredOutpostArn,
  final String? region,

  /// The replication group to which this cache cluster belongs.
  final String? replicationGroupId,

  /// List VPC security groups associated with the cache cluster.
  final List<String>? securityGroupIds,

  /// The number of days for which ElastiCache will
  /// retain automatic cache cluster snapshots before deleting them.
  final int? snapshotRetentionLimit,

  /// Daily time range (in UTC) during which ElastiCache will
  /// begin taking a daily snapshot of the cache cluster.
  final String? snapshotWindow,

  /// Name of the subnet group associated to the cache cluster.
  final String? subnetGroupName,

  /// Tags assigned to the resource
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'cacheNodes': ?switch (cacheNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterCacheNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'clusterAddress': ?clusterAddress,
      'clusterId': ?clusterId,
      'configurationEndpoint': ?configurationEndpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'ipDiscovery': ?ipDiscovery,
      'logDeliveryConfigurations': ?switch (logDeliveryConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterLogDeliveryConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceWindow': ?maintenanceWindow,
      'networkType': ?networkType,
      'nodeType': ?nodeType,
      'notificationTopicArn': ?notificationTopicArn,
      'numCacheNodes': ?numCacheNodes,
      'parameterGroupName': ?parameterGroupName,
      'port': ?port,
      'preferredOutpostArn': ?preferredOutpostArn,
      'region': ?region,
      'replicationGroupId': ?replicationGroupId,
      'securityGroupIds': ?securityGroupIds,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'snapshotWindow': ?snapshotWindow,
      'subnetGroupName': ?subnetGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      cacheNodes: pulumi.decodeOptional(
        map['cacheNodes'],
        (value) => pulumi.decodeObjectList(value, GetClusterCacheNode.fromMap),
      ),
      clusterAddress: pulumi.decodeOptional(
        map['clusterAddress'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      configurationEndpoint: pulumi.decodeOptional(
        map['configurationEndpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipDiscovery: pulumi.decodeOptional(
        map['ipDiscovery'],
        pulumi.decodeString,
      ),
      logDeliveryConfigurations: pulumi.decodeOptional(
        map['logDeliveryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterLogDeliveryConfiguration.fromMap,
        ),
      ),
      maintenanceWindow: pulumi.decodeOptional(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      notificationTopicArn: pulumi.decodeOptional(
        map['notificationTopicArn'],
        pulumi.decodeString,
      ),
      numCacheNodes: pulumi.decodeOptional(
        map['numCacheNodes'],
        pulumi.decodeInt,
      ),
      parameterGroupName: pulumi.decodeOptional(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      preferredOutpostArn: pulumi.decodeOptional(
        map['preferredOutpostArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationGroupId: pulumi.decodeOptional(
        map['replicationGroupId'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotRetentionLimit: pulumi.decodeOptional(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeOptional(
        map['snapshotWindow'],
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
    );
  }
}
