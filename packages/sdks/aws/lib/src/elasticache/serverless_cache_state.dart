// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cache_cache_usage_limits.dart';
import 'serverless_cache_endpoint.dart';
import 'serverless_cache_reader_endpoint.dart';
import 'serverless_cache_timeouts.dart';

/// Input properties used for looking up and filtering ServerlessCache resources.
class const ServerlessCacheState({
  /// ARN of the serverless cache.
  final pulumi.Input<String?>? arn,

  /// Sets the cache usage limits for storage and ElastiCache Processing Units for the cache. See `cacheUsageLimits` Block for details.
  final pulumi.Input<ServerlessCacheCacheUsageLimits?>? cacheUsageLimits,

  /// Connectivity option for the cache. Valid values are `vpc` (reachable only from within a VPC) and `public` (reachable over the internet, `valkey` only). Defaults to `vpc`. A `public` endpoint requires `engine` `valkey` with `majorEngineVersion` `9` or later, requires IAM authentication over TLS 1.3, and is created without `subnetIds` or `securityGroupIds`. These `public` requirements are enforced by AWS and are not validated by the provider, so an invalid combination fails at apply time with the AWS API error rather than during `plan`. This value cannot be changed after creation.
  final pulumi.Input<String?>? connectionType,

  /// Timestamp of when the serverless cache was created.
  final pulumi.Input<String?>? createTime,

  /// The daily time that snapshots will be created from the new serverless cache. Only supported for engine types `"redis"` or `"valkey"`. Defaults to `0`.
  final pulumi.Input<String?>? dailySnapshotTime,

  /// User-provided description for the serverless cache. The default is NULL.
  final pulumi.Input<String?>? description,

  /// Represents the information required for client programs to connect to a cache node. See `endpoint` Block for details.
  final pulumi.Input<List<ServerlessCacheEndpoint>?>? endpoints,

  /// Name of the cache engine to be used for this cache cluster. Valid values are `memcached`, `redis` or `valkey`.
  final pulumi.Input<String?>? engine,

  /// The name and version number of the engine the serverless cache is compatible with.
  final pulumi.Input<String?>? fullEngineVersion,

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

  /// Represents the information required for client programs to connect to a cache node. See `readerEndpoint` Block for details.
  final pulumi.Input<List<ServerlessCacheReaderEndpoint>?>? readerEndpoints,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of the one or more VPC security groups to be associated with the serverless cache. The security group will authorize traffic access for the VPC end-point (private-link). If no other information is given this will be the VPC’s Default Security Group that is associated with the cluster VPC end-point.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// The list of ARN(s) of the snapshot that the new serverless cache will be created from. Only supported for engine types `"redis"` or `"valkey"`.
  final pulumi.Input<List<String>?>? snapshotArnsToRestores,

  /// The number of snapshots that will be retained for the serverless cache that is being created. As new snapshots beyond this limit are added, the oldest snapshots will be deleted on a rolling basis. Only supported for engine types `"redis"` or `"valkey"`.
  final pulumi.Input<int?>? snapshotRetentionLimit,

  /// The current status of the serverless cache. The allowed values are CREATING, AVAILABLE, DELETING, CREATE-FAILED and MODIFYING.
  final pulumi.Input<String?>? status,

  /// A list of the identifiers of the subnets where the VPC endpoint for the serverless cache will be deployed. All the subnetIds must belong to the same VPC.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ServerlessCacheTimeouts?>? timeouts,

  /// The identifier of the UserGroup to be associated with the serverless cache. Available for Redis and Valkey. Default is NULL.
  final pulumi.Input<String?>? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cacheUsageLimits':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessCacheCacheUsageLimits,
            Map<String, dynamic>
          >(cacheUsageLimits, (value) => value.toMap()),
      'connectionType': ?connectionType,
      'createTime': ?createTime,
      'dailySnapshotTime': ?dailySnapshotTime,
      'description': ?description,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCacheEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCacheEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'engine': ?engine,
      'fullEngineVersion': ?fullEngineVersion,
      'kmsKeyId': ?kmsKeyId,
      'majorEngineVersion': ?majorEngineVersion,
      'name': ?name,
      'networkType': ?networkType,
      'readerEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessCacheReaderEndpoint>,
            List<Map<String, dynamic>>
          >(
            readerEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessCacheReaderEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'snapshotArnsToRestores': ?snapshotArnsToRestores,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'status': ?status,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cacheUsageLimits: pulumi.decodeOptionalObjectInput(
        map['cacheUsageLimits'],
        ServerlessCacheCacheUsageLimits.fromMap,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ServerlessCacheEndpoint.fromMap),
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      fullEngineVersion: pulumi.decodeOptionalInput(
        map['fullEngineVersion'],
        pulumi.decodeString,
      ),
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
      readerEndpoints: pulumi.decodeOptionalInput(
        map['readerEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerlessCacheReaderEndpoint.fromMap,
        ),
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
