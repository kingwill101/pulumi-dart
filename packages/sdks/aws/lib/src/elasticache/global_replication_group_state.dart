// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_replication_group_global_node_group.dart';

/// Input properties used for looking up and filtering GlobalReplicationGroup resources.
class const GlobalReplicationGroupState({
  /// The ARN of the ElastiCache Global Replication Group.
  final pulumi.Input<String?>? arn,

  /// A flag that indicate whether the encryption at rest is enabled.
  final pulumi.Input<bool?>? atRestEncryptionEnabled,

  /// A flag that indicate whether AuthToken (password) is enabled.
  final pulumi.Input<bool?>? authTokenEnabled,

  /// Specifies whether read-only replicas will be automatically promoted to read/write primary if the existing primary fails.
  /// When creating, by default the Global Replication Group inherits the automatic failover setting of the primary replication group.
  final pulumi.Input<bool?>? automaticFailoverEnabled,

  /// The instance class used.
  /// See AWS documentation for information on [supported node types](https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/CacheNodes.SupportedTypes.html)
  /// and [guidance on selecting node types](https://docs.aws.amazon.com/AmazonElastiCache/latest/red-ug/nodes-select-size.html).
  /// When creating, by default the Global Replication Group inherits the node type of the primary replication group.
  final pulumi.Input<String?>? cacheNodeType,

  /// Indicates whether the Global Datastore is cluster enabled.
  final pulumi.Input<bool?>? clusterEnabled,

  /// The name of the cache engine to be used for the clusters in this global replication group.
  /// When creating, by default the Global Replication Group inherits the engine of the primary replication group.
  /// If an engine is specified, the Global Replication Group and all member replication groups will be upgraded to this engine.
  /// Valid values are `redis` or `valkey`.
  /// Default is `redis` if `engineVersion` is specified.
  final pulumi.Input<String?>? engine,

  /// Engine version to use for the Global Replication Group.
  /// When creating, by default the Global Replication Group inherits the version of the primary replication group.
  /// If a version is specified, the Global Replication Group and all member replication groups will be upgraded to this version.
  /// Cannot be downgraded without replacing the Global Replication Group and all member replication groups.
  /// When the version is 7 or higher, the major and minor version should be set, e.g., `7.2`.
  /// When the version is 6, the major and minor version can be set, e.g., `6.2`,
  /// or the minor version can be unspecified which will use the latest version at creation time, e.g., `6.x`.
  /// The actual engine version used is returned in the attribute `engineVersionActual`, see Attribute Reference below.
  final pulumi.Input<String?>? engineVersion,

  /// The full version number of the cache engine running on the members of this global replication group.
  final pulumi.Input<String?>? engineVersionActual,

  /// Set of node groups (shards) on the global replication group.
  /// Has the values:
  final pulumi.Input<List<GlobalReplicationGroupGlobalNodeGroup>?>?
  globalNodeGroups,

  /// A user-created description for the global replication group.
  final pulumi.Input<String?>? globalReplicationGroupDescription,

  /// The full ID of the global replication group.
  final pulumi.Input<String?>? globalReplicationGroupId,

  /// The suffix name of a Global Datastore. If `globalReplicationGroupIdSuffix` is changed, creates a new resource.
  final pulumi.Input<String?>? globalReplicationGroupIdSuffix,

  /// The number of node groups (shards) on the global replication group.
  final pulumi.Input<int?>? numNodeGroups,

  /// An ElastiCache Parameter Group to use for the Global Replication Group.
  /// Required when upgrading a major engine version, but will be ignored if left configured after the upgrade is complete. Specifying without a major version upgrade will fail. When a replication group joins a global datastore, AWS auto-generates a new parameter group (prefixed `global-datastore-`) derived from the primary's parameter group. Note that ElastiCache creates a copy of this parameter group for each member replication group.
  final pulumi.Input<String?>? parameterGroupName,

  /// The ID of the primary cluster that accepts writes and will replicate updates to the secondary cluster. Changing this value will trigger a failover to the specified replication group.
  final pulumi.Input<String?>? primaryReplicationGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// A flag that indicates whether the encryption in transit is enabled.
  final pulumi.Input<bool?>? transitEncryptionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'atRestEncryptionEnabled': ?atRestEncryptionEnabled,
      'authTokenEnabled': ?authTokenEnabled,
      'automaticFailoverEnabled': ?automaticFailoverEnabled,
      'cacheNodeType': ?cacheNodeType,
      'clusterEnabled': ?clusterEnabled,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'engineVersionActual': ?engineVersionActual,
      'globalNodeGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlobalReplicationGroupGlobalNodeGroup>,
            List<Map<String, dynamic>>
          >(
            globalNodeGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalReplicationGroupGlobalNodeGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalReplicationGroupDescription': ?globalReplicationGroupDescription,
      'globalReplicationGroupId': ?globalReplicationGroupId,
      'globalReplicationGroupIdSuffix': ?globalReplicationGroupIdSuffix,
      'numNodeGroups': ?numNodeGroups,
      'parameterGroupName': ?parameterGroupName,
      'primaryReplicationGroupId': ?primaryReplicationGroupId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitEncryptionEnabled': ?transitEncryptionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      atRestEncryptionEnabled: pulumi.decodeOptionalInput(
        map['atRestEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      authTokenEnabled: pulumi.decodeOptionalInput(
        map['authTokenEnabled'],
        pulumi.decodeBool,
      ),
      automaticFailoverEnabled: pulumi.decodeOptionalInput(
        map['automaticFailoverEnabled'],
        pulumi.decodeBool,
      ),
      cacheNodeType: pulumi.decodeOptionalInput(
        map['cacheNodeType'],
        pulumi.decodeString,
      ),
      clusterEnabled: pulumi.decodeOptionalInput(
        map['clusterEnabled'],
        pulumi.decodeBool,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      engineVersionActual: pulumi.decodeOptionalInput(
        map['engineVersionActual'],
        pulumi.decodeString,
      ),
      globalNodeGroups: pulumi.decodeOptionalInput(
        map['globalNodeGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalReplicationGroupGlobalNodeGroup.fromMap,
        ),
      ),
      globalReplicationGroupDescription: pulumi.decodeOptionalInput(
        map['globalReplicationGroupDescription'],
        pulumi.decodeString,
      ),
      globalReplicationGroupId: pulumi.decodeOptionalInput(
        map['globalReplicationGroupId'],
        pulumi.decodeString,
      ),
      globalReplicationGroupIdSuffix: pulumi.decodeOptionalInput(
        map['globalReplicationGroupIdSuffix'],
        pulumi.decodeString,
      ),
      numNodeGroups: pulumi.decodeOptionalInput(
        map['numNodeGroups'],
        pulumi.decodeInt,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      primaryReplicationGroupId: pulumi.decodeOptionalInput(
        map['primaryReplicationGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitEncryptionEnabled: pulumi.decodeOptionalInput(
        map['transitEncryptionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
