// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_cache_cache_usage_limits.dart';
import 'get_serverless_cache_endpoint.dart';
import 'get_serverless_cache_reader_endpoint.dart';

/// Result data returned by getServerlessCache.
class const GetServerlessCacheResult({
  /// ARN of the serverless cache.
  final String? arn,

  /// The cache usage limits for storage and ElastiCache Processing Units for the cache. See `cacheUsageLimits` Block for details.
  final GetServerlessCacheCacheUsageLimits? cacheUsageLimits,

  /// Connectivity option for the cache. Either `vpc` (reachable only from within a VPC) or `public` (reachable over the internet).
  final String? connectionType,

  /// Timestamp of when the serverless cache was created.
  final String? createTime,

  /// The daily time that snapshots will be created from the new serverless cache. Only available for engine types `"redis"` and `"valkey"`.
  final String? dailySnapshotTime,

  /// Description of the serverless cache.
  final String? description,

  /// Represents the information required for client programs to connect to the cache. See `endpoint` Block for details.
  final GetServerlessCacheEndpoint? endpoint,

  /// Name of the cache engine.
  final String? engine,

  /// The name and version number of the engine the serverless cache is compatible with.
  final String? fullEngineVersion,

  /// ARN of the customer managed key for encrypting the data at rest.
  final String? kmsKeyId,

  /// The version number of the engine the serverless cache is compatible with.
  final String? majorEngineVersion,
  final String? name,

  /// Represents the information required for client programs to connect to a cache node. See `readerEndpoint` Block for details.
  final GetServerlessCacheReaderEndpoint? readerEndpoint,
  final String? region,

  /// A list of the one or more VPC security groups associated with the serverless cache.
  final List<String>? securityGroupIds,

  /// The number of snapshots that will be retained for the serverless cache. Available for Redis only.
  final int? snapshotRetentionLimit,

  /// The current status of the serverless cache.
  final String? status,

  /// A list of the identifiers of the subnets where the VPC endpoint for the serverless cache are deployed.
  final List<String>? subnetIds,

  /// The identifier of the UserGroup associated with the serverless cache. Available for Redis and Valkey.
  final String? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cacheUsageLimits': ?cacheUsageLimits?.toMap(),
      'connectionType': ?connectionType,
      'createTime': ?createTime,
      'dailySnapshotTime': ?dailySnapshotTime,
      'description': ?description,
      'endpoint': ?endpoint?.toMap(),
      'engine': ?engine,
      'fullEngineVersion': ?fullEngineVersion,
      'kmsKeyId': ?kmsKeyId,
      'majorEngineVersion': ?majorEngineVersion,
      'name': ?name,
      'readerEndpoint': ?readerEndpoint?.toMap(),
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'status': ?status,
      'subnetIds': ?subnetIds,
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cacheUsageLimits: pulumi.decodeNullableObject(
        map['cacheUsageLimits'],
        GetServerlessCacheCacheUsageLimits.fromMap,
      ),
      connectionType: pulumi.decodeOptional(
        map['connectionType'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dailySnapshotTime: pulumi.decodeOptional(
        map['dailySnapshotTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeNullableObject(
        map['endpoint'],
        GetServerlessCacheEndpoint.fromMap,
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      fullEngineVersion: pulumi.decodeOptional(
        map['fullEngineVersion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      majorEngineVersion: pulumi.decodeOptional(
        map['majorEngineVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      readerEndpoint: pulumi.decodeNullableObject(
        map['readerEndpoint'],
        GetServerlessCacheReaderEndpoint.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapshotRetentionLimit: pulumi.decodeOptional(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userGroupId: pulumi.decodeOptional(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
