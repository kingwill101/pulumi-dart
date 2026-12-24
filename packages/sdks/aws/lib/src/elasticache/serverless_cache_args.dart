// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cache_cache_usage_limits.dart';
import 'serverless_cache_timeouts.dart';

/// {@template pulumi_elasticache_serverless_cache_serverless_cache_args_doc}
/// The set of arguments for ServerlessCache.
/// {@endtemplate}
/// {@macro pulumi_elasticache_serverless_cache_serverless_cache_args_doc}
class const ServerlessCacheArgs({
  /// Sets the cache usage limits for storage and ElastiCache Processing Units for the cache. See `cacheUsageLimits` Block for details.
  final pulumi.Input<ServerlessCacheCacheUsageLimits?>? cacheUsageLimits,

  /// Connectivity option for the cache. Valid values are `vpc` (reachable only from within a VPC) and `public` (reachable over the internet, `valkey` only). Defaults to `vpc`. A `public` endpoint requires `engine` `valkey` with `majorEngineVersion` `9` or later, requires IAM authentication over TLS 1.3, and is created without `subnetIds` or `securityGroupIds`. These `public` requirements are enforced by AWS and are not validated by the provider, so an invalid combination fails at apply time with the AWS API error rather than during `plan`. This value cannot be changed after creation.
  final pulumi.Input<String?>? connectionType,

  /// The daily time that snapshots will be created from the new serverless cache. Only supported for engine types `"redis"` or `"valkey"`. Defaults to `0`.
  final pulumi.Input<String?>? dailySnapshotTime,

  /// User-provided description for the serverless cache. The default is NULL.
  final pulumi.Input<String?>? description,

  /// Name of the cache engine to be used for this cache cluster. Valid values are `memcached`, `redis` or `valkey`.
  required final pulumi.Input<String> engine,

  /// ARN of the customer managed key for encrypting the data at rest. If no KMS key is provided, a default service key is used.
  final pulumi.Input<String?>? kmsKeyId,

  /// The version of the cache engine that will be used to create the serverless cache.
  /// See [Describe Cache Engine Versions](https://docs.aws.amazon.com/cli/latest/reference/elasticache/describe-cache-engine-versions.html) in the AWS Documentation for supported versions.
  final pulumi.Input<String?>? majorEngineVersion,

  /// The Cluster name which serves as a unique identifier to the serverless cache
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// IP protocol version used by the serverless cache. Valid values are `ipv4`, `ipv6`, or `dualStack`. `ipv6` is only supported with IPv6-only subnets. If not specified, defaults to `ipv4`, unless all provided subnets are IPv6-only, in which case it defaults to `ipv6`.
  final pulumi.Input<String?>? networkType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of the one or more VPC security groups to be associated with the serverless cache. The security group will authorize traffic access for the VPC end-point (private-link). If no other information is given this will be the VPC’s Default Security Group that is associated with the cluster VPC end-point.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// The list of ARN(s) of the snapshot that the new serverless cache will be created from. Only supported for engine types `"redis"` or `"valkey"`.
  final pulumi.Input<List<String>?>? snapshotArnsToRestores,

  /// The number of snapshots that will be retained for the serverless cache that is being created. As new snapshots beyond this limit are added, the oldest snapshots will be deleted on a rolling basis. Only supported for engine types `"redis"` or `"valkey"`.
  final pulumi.Input<int?>? snapshotRetentionLimit,

  /// A list of the identifiers of the subnets where the VPC endpoint for the serverless cache will be deployed. All the subnetIds must belong to the same VPC.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ServerlessCacheTimeouts?>? timeouts,

  /// The identifier of the UserGroup to be associated with the serverless cache. Available for Redis and Valkey. Default is NULL.
  final pulumi.Input<String?>? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheUsageLimits':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessCacheCacheUsageLimits,
            Map<String, dynamic>
          >(cacheUsageLimits, (value) => value.toMap()),
      'connectionType': ?connectionType,
      'dailySnapshotTime': ?dailySnapshotTime,
      'description': ?description,
      'engine': engine,
      'kmsKeyId': ?kmsKeyId,
      'majorEngineVersion': ?majorEngineVersion,
      'name': ?name,
      'networkType': ?networkType,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'snapshotArnsToRestores': ?snapshotArnsToRestores,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessCacheTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheUsageLimits: pulumi.decodeOptionalObjectInput(
        map['cacheUsageLimits'],
        ServerlessCacheCacheUsageLimits.fromMap,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      dailySnapshotTime: pulumi.decodeOptionalInput(
        map['dailySnapshotTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      majorEngineVersion: pulumi.decodeOptionalInput(
        map['majorEngineVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotArnsToRestores: pulumi.decodeOptionalInput(
        map['snapshotArnsToRestores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotRetentionLimit: pulumi.decodeOptionalInput(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ServerlessCacheTimeouts.fromMap,
      ),
      userGroupId: pulumi.decodeOptionalInput(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
