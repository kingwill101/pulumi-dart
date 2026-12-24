// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All Redis Settings. Few possible keys: rdb-backup-enabled,rdb-storage-connection-string,rdb-backup-frequency,maxmemory-delta, maxmemory-policy,notify-keyspace-events, aof-backup-enabled, aof-storage-connection-string-0, aof-storage-connection-string-1 etc.
class const RedisCommonPropertiesRedisConfigurationResponse({
  /// Specifies whether AAD based authentication has been enabled or disabled for the cache
  final pulumi.Input<String?>? aadEnabled,

  /// Specifies whether the aof backup is enabled
  final pulumi.Input<String?>? aofBackupEnabled,

  /// First storage account connection string
  final pulumi.Input<String?>? aofStorageConnectionString0,

  /// Second storage account connection string
  final pulumi.Input<String?>? aofStorageConnectionString1,

  /// Specifies whether the authentication is disabled. Setting this property is highly discouraged from security point of view; you should never disable authentication using this property!
  final pulumi.Input<String?>? authnotrequired,

  /// The max clients config
  required final pulumi.Input<String> maxclients,

  /// Value in megabytes reserved for fragmentation per shard
  final pulumi.Input<String?>? maxfragmentationmemoryReserved,

  /// Value in megabytes reserved for non-cache usage per shard e.g. failover.
  final pulumi.Input<String?>? maxmemoryDelta,

  /// The eviction strategy used when your data won't fit within its memory limit.
  final pulumi.Input<String?>? maxmemoryPolicy,

  /// Value in megabytes reserved for non-cache usage per shard e.g. failover.
  final pulumi.Input<String?>? maxmemoryReserved,

  /// The keyspace events which should be monitored.
  final pulumi.Input<String?>? notifyKeyspaceEvents,

  /// Preferred auth method to communicate to storage account used for data archive, specify SAS or ManagedIdentity, default value is SAS
  required final pulumi.Input<String> preferredDataArchiveAuthMethod,

  /// Preferred auth method to communicate to storage account used for data persistence, specify SAS or ManagedIdentity, default value is SAS
  final pulumi.Input<String?>? preferredDataPersistenceAuthMethod,

  /// Specifies whether the RDB backup is enabled
  final pulumi.Input<String?>? rdbBackupEnabled,

  /// Specifies the frequency for creating rdb backup in minutes. Valid values: (15, 30, 60, 360, 720, 1440)
  final pulumi.Input<String?>? rdbBackupFrequency,

  /// Specifies the maximum number of snapshots for rdb backup
  final pulumi.Input<String?>? rdbBackupMaxSnapshotCount,

  /// The storage account connection string for storing rdb file
  final pulumi.Input<String?>? rdbStorageConnectionString,

  /// SubscriptionId of the storage account for persistence (aof/rdb) using ManagedIdentity.
  final pulumi.Input<String?>? storageSubscriptionId,

  /// Zonal Configuration
  required final pulumi.Input<String> zonalConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadEnabled': ?aadEnabled,
      'aofBackupEnabled': ?aofBackupEnabled,
      'aofStorageConnectionString0': ?aofStorageConnectionString0,
      'aofStorageConnectionString1': ?aofStorageConnectionString1,
      'authnotrequired': ?authnotrequired,
      'maxclients': maxclients,
      'maxfragmentationmemoryReserved': ?maxfragmentationmemoryReserved,
      'maxmemoryDelta': ?maxmemoryDelta,
      'maxmemoryPolicy': ?maxmemoryPolicy,
      'maxmemoryReserved': ?maxmemoryReserved,
      'notifyKeyspaceEvents': ?notifyKeyspaceEvents,
      'preferredDataArchiveAuthMethod': preferredDataArchiveAuthMethod,
      'preferredDataPersistenceAuthMethod': ?preferredDataPersistenceAuthMethod,
      'rdbBackupEnabled': ?rdbBackupEnabled,
      'rdbBackupFrequency': ?rdbBackupFrequency,
      'rdbBackupMaxSnapshotCount': ?rdbBackupMaxSnapshotCount,
      'rdbStorageConnectionString': ?rdbStorageConnectionString,
      'storageSubscriptionId': ?storageSubscriptionId,
      'zonalConfiguration': zonalConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadEnabled: pulumi.decodeOptionalInput(
        map['aadEnabled'],
        pulumi.decodeString,
      ),
      aofBackupEnabled: pulumi.decodeOptionalInput(
        map['aofBackupEnabled'],
        pulumi.decodeString,
      ),
      aofStorageConnectionString0: pulumi.decodeOptionalInput(
        map['aofStorageConnectionString0'],
        pulumi.decodeString,
      ),
      aofStorageConnectionString1: pulumi.decodeOptionalInput(
        map['aofStorageConnectionString1'],
        pulumi.decodeString,
      ),
      authnotrequired: pulumi.decodeOptionalInput(
        map['authnotrequired'],
        pulumi.decodeString,
      ),
      maxclients: pulumi.decodeInput(map['maxclients'], pulumi.decodeString),
      maxfragmentationmemoryReserved: pulumi.decodeOptionalInput(
        map['maxfragmentationmemoryReserved'],
        pulumi.decodeString,
      ),
      maxmemoryDelta: pulumi.decodeOptionalInput(
        map['maxmemoryDelta'],
        pulumi.decodeString,
      ),
      maxmemoryPolicy: pulumi.decodeOptionalInput(
        map['maxmemoryPolicy'],
        pulumi.decodeString,
      ),
      maxmemoryReserved: pulumi.decodeOptionalInput(
        map['maxmemoryReserved'],
        pulumi.decodeString,
      ),
      notifyKeyspaceEvents: pulumi.decodeOptionalInput(
        map['notifyKeyspaceEvents'],
        pulumi.decodeString,
      ),
      preferredDataArchiveAuthMethod: pulumi.decodeInput(
        map['preferredDataArchiveAuthMethod'],
        pulumi.decodeString,
      ),
      preferredDataPersistenceAuthMethod: pulumi.decodeOptionalInput(
        map['preferredDataPersistenceAuthMethod'],
        pulumi.decodeString,
      ),
      rdbBackupEnabled: pulumi.decodeOptionalInput(
        map['rdbBackupEnabled'],
        pulumi.decodeString,
      ),
      rdbBackupFrequency: pulumi.decodeOptionalInput(
        map['rdbBackupFrequency'],
        pulumi.decodeString,
      ),
      rdbBackupMaxSnapshotCount: pulumi.decodeOptionalInput(
        map['rdbBackupMaxSnapshotCount'],
        pulumi.decodeString,
      ),
      rdbStorageConnectionString: pulumi.decodeOptionalInput(
        map['rdbStorageConnectionString'],
        pulumi.decodeString,
      ),
      storageSubscriptionId: pulumi.decodeOptionalInput(
        map['storageSubscriptionId'],
        pulumi.decodeString,
      ),
      zonalConfiguration: pulumi.decodeInput(
        map['zonalConfiguration'],
        pulumi.decodeString,
      ),
    );
  }
}
