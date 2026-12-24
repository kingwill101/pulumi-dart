// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_identity.dart';
import 'cache_patch_schedule.dart';
import 'cache_redis_configuration.dart';

/// Input properties used for looking up and filtering Cache resources.
class const CacheState({
  /// Whether access key authentication is enabled? Defaults to `true`. `activeDirectoryAuthenticationEnabled` must be set to `true` to disable access key authentication.
  final pulumi.Input<bool?>? accessKeysAuthenticationEnabled,

  /// The size of the Redis cache to deploy. Valid values for a SKU `family` of C (Basic/Standard) are `0, 1, 2, 3, 4, 5, 6`, and for P (Premium) `family` are `1, 2, 3, 4, 5`.
  final pulumi.Input<int?>? capacity,

  /// The SKU family/pricing group to use. Valid values are `C` (for Basic/Standard SKU family) and `P` (for `Premium`)
  final pulumi.Input<String?>? family,

  /// The Hostname of the Redis Instance
  final pulumi.Input<String?>? hostname,

  /// An `identity` block as defined below.
  final pulumi.Input<CacheIdentity?>? identity,

  /// The location of the resource group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The minimum TLS version. Possible values are `1.0`, `1.1` and `1.2`. Defaults to `1.0`.
  ///
  /// &gt; **NOTE:** Azure Services will require TLS 1.2+ by August 2025, please see this [announcement](https://azure.microsoft.com/en-us/updates/v2/update-retirement-tls1-0-tls1-1-versions-azure-services/) for more.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// The name of the Redis instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Enable the non-SSL port (6379) - disabled by default.
  final pulumi.Input<bool?>? nonSslPortEnabled,

  /// A list of `patchSchedule` blocks as defined below.
  final pulumi.Input<List<CachePatchSchedule>?>? patchSchedules,

  /// The non-SSL Port of the Redis Instance
  final pulumi.Input<int?>? port,

  /// The Primary Access Key for the Redis Instance
  final pulumi.Input<String?>? primaryAccessKey,

  /// The primary connection string of the Redis Instance.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The Static IP Address to assign to the Redis Cache when hosted inside the Virtual Network. This argument implies the use of `subnetId`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateStaticIpAddress,

  /// Whether or not public network access is allowed for this Redis Cache. `true` means this resource could be accessed by both public and private endpoint. `false` means only private endpoint access is allowed. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// A `redisConfiguration` block as defined below - with some limitations by SKU - defaults/details are shown below.
  final pulumi.Input<CacheRedisConfiguration?>? redisConfiguration,

  /// Redis version. Only major version needed. Possible values are `4` and `6`. Defaults to `6`.
  final pulumi.Input<String?>? redisVersion,

  /// Amount of replicas to create per master for this Redis Cache.
  ///
  /// &gt; **Note:** Configuring the number of replicas per master is only available when using the Premium SKU and cannot be used in conjunction with shards.
  final pulumi.Input<int?>? replicasPerMaster,

  /// Amount of replicas to create per primary for this Redis Cache. If both `replicasPerPrimary` and `replicasPerMaster` are set, they need to be equal.
  final pulumi.Input<int?>? replicasPerPrimary,

  /// The name of the resource group in which to create the Redis instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Secondary Access Key for the Redis Instance
  final pulumi.Input<String?>? secondaryAccessKey,

  /// The secondary connection string of the Redis Instance.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// *Only available when using the Premium SKU* The number of Shards to create on the Redis Cluster.
  final pulumi.Input<int?>? shardCount,

  /// The SKU of Redis to use. Possible values are `Basic`, `Standard` and `Premium`.
  ///
  /// &gt; **Note** Downgrading the SKU will force a new resource to be created.
  final pulumi.Input<String?>? skuName,

  /// The SSL Port of the Redis Instance
  final pulumi.Input<int?>? sslPort,

  /// *Only available when using the Premium SKU* The ID of the Subnet within which the Redis Cache should be deployed. This Subnet must only contain Azure Cache for Redis instances without any other type of resources. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A mapping of tenant settings to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tenantSettings,

  /// Specifies a list of Availability Zones in which this Redis Cache should be located. Changing this forces a new Redis Cache to be created.
  ///
  /// &gt; **Please Note:** Availability Zones are [in Preview and only supported in several regions at this time](https://docs.microsoft.com/azure/availability-zones/az-overview) - as such you must be opted into the Preview to use this functionality. You can [opt into the Availability Zones Preview in the Azure Portal](https://aka.ms/azenroll).
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeysAuthenticationEnabled': ?accessKeysAuthenticationEnabled,
      'capacity': ?capacity,
      'family': ?family,
      'hostname': ?hostname,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            CacheIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'minimumTlsVersion': ?minimumTlsVersion,
      'name': ?name,
      'nonSslPortEnabled': ?nonSslPortEnabled,
      'patchSchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CachePatchSchedule>,
            List<Map<String, dynamic>>
          >(
            patchSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  CachePatchSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': ?port,
      'primaryAccessKey': ?primaryAccessKey,
      'primaryConnectionString': ?primaryConnectionString,
      'privateStaticIpAddress': ?privateStaticIpAddress,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'redisConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CacheRedisConfiguration,
            Map<String, dynamic>
          >(redisConfiguration, (value) => value.toMap()),
      'redisVersion': ?redisVersion,
      'replicasPerMaster': ?replicasPerMaster,
      'replicasPerPrimary': ?replicasPerPrimary,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'shardCount': ?shardCount,
      'skuName': ?skuName,
      'sslPort': ?sslPort,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tenantSettings': ?tenantSettings,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeysAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['accessKeysAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        CacheIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nonSslPortEnabled: pulumi.decodeOptionalInput(
        map['nonSslPortEnabled'],
        pulumi.decodeBool,
      ),
      patchSchedules: pulumi.decodeOptionalInput(
        map['patchSchedules'],
        (value) => pulumi.decodeObjectList(value, CachePatchSchedule.fromMap),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      privateStaticIpAddress: pulumi.decodeOptionalInput(
        map['privateStaticIpAddress'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      redisConfiguration: pulumi.decodeOptionalObjectInput(
        map['redisConfiguration'],
        CacheRedisConfiguration.fromMap,
      ),
      redisVersion: pulumi.decodeOptionalInput(
        map['redisVersion'],
        pulumi.decodeString,
      ),
      replicasPerMaster: pulumi.decodeOptionalInput(
        map['replicasPerMaster'],
        pulumi.decodeInt,
      ),
      replicasPerPrimary: pulumi.decodeOptionalInput(
        map['replicasPerPrimary'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      shardCount: pulumi.decodeOptionalInput(
        map['shardCount'],
        pulumi.decodeInt,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      sslPort: pulumi.decodeOptionalInput(map['sslPort'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantSettings: pulumi.decodeOptionalInput(
        map['tenantSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
