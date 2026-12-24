// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cache_patch_schedule.dart';
import 'get_cache_redis_configuration.dart';

/// Result data returned by getCache.
class const GetCacheResult({
  /// Specifies if access key authentication is enabled.
  final bool? accessKeysAuthenticationEnabled,

  /// The size of the Redis Cache deployed.
  final int? capacity,

  /// The SKU family/pricing group used. Possible values are `C` (for Basic/Standard SKU family) and `P` (for `Premium`)
  final String? family,

  /// The Hostname of the Redis Instance
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of the Redis Cache.
  final String? location,

  /// The minimum TLS version.
  final String? minimumTlsVersion,
  final String? name,
  final bool? nonSslPortEnabled,

  /// A list of `patchSchedule` blocks as defined below.
  final List<GetCachePatchSchedule>? patchSchedules,

  /// The non-SSL Port of the Redis Instance
  final int? port,

  /// The Primary Access Key for the Redis Instance
  final String? primaryAccessKey,

  /// The primary connection string of the Redis Instance.
  final String? primaryConnectionString,

  /// The Static IP Address assigned to the Redis Cache when hosted inside the Virtual Network.
  final String? privateStaticIpAddress,

  /// A `redisConfiguration` block as defined below.
  final List<GetCacheRedisConfiguration>? redisConfigurations,
  final String? resourceGroupName,

  /// The Secondary Access Key for the Redis Instance
  final String? secondaryAccessKey,

  /// The secondary connection string of the Redis Instance.
  final String? secondaryConnectionString,
  final int? shardCount,

  /// The SKU of Redis used. Possible values are `Basic`, `Standard` and `Premium`.
  final String? skuName,

  /// The SSL Port of the Redis Instance
  final int? sslPort,
  final String? subnetId,
  final Map<String, String>? tags,

  /// A list of Availability Zones in which this Redis Cache is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeysAuthenticationEnabled': ?accessKeysAuthenticationEnabled,
      'capacity': ?capacity,
      'family': ?family,
      'hostname': ?hostname,
      'id': ?id,
      'location': ?location,
      'minimumTlsVersion': ?minimumTlsVersion,
      'name': ?name,
      'nonSslPortEnabled': ?nonSslPortEnabled,
      'patchSchedules': ?switch (patchSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCachePatchSchedule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'port': ?port,
      'primaryAccessKey': ?primaryAccessKey,
      'primaryConnectionString': ?primaryConnectionString,
      'privateStaticIpAddress': ?privateStaticIpAddress,
      'redisConfigurations': ?switch (redisConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCacheRedisConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'shardCount': ?shardCount,
      'skuName': ?skuName,
      'sslPort': ?sslPort,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeysAuthenticationEnabled: pulumi.decodeOptional(
        map['accessKeysAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptional(map['family'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumTlsVersion: pulumi.decodeOptional(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nonSslPortEnabled: pulumi.decodeOptional(
        map['nonSslPortEnabled'],
        pulumi.decodeBool,
      ),
      patchSchedules: pulumi.decodeOptional(
        map['patchSchedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetCachePatchSchedule.fromMap),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      privateStaticIpAddress: pulumi.decodeOptional(
        map['privateStaticIpAddress'],
        pulumi.decodeString,
      ),
      redisConfigurations: pulumi.decodeOptional(
        map['redisConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetCacheRedisConfiguration.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      shardCount: pulumi.decodeOptional(map['shardCount'], pulumi.decodeInt),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      sslPort: pulumi.decodeOptional(map['sslPort'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
