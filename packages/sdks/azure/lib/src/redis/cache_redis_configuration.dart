// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheRedisConfiguration({
  /// Enable Microsoft Entra (AAD) authentication. Defaults to `false`.
  final pulumi.Input<bool?>? activeDirectoryAuthenticationEnabled,

  /// Enable or disable AOF persistence for this Redis Cache. Defaults to `false`.
  ///
  /// &gt; **NOTE:** `aofBackupEnabled` can only be set when SKU is `Premium`.
  final pulumi.Input<bool?>? aofBackupEnabled,

  /// First Storage Account connection string for AOF persistence.
  final pulumi.Input<String?>? aofStorageConnectionString0,

  /// Second Storage Account connection string for AOF persistence.
  ///
  /// Example usage:
  final pulumi.Input<String?>? aofStorageConnectionString1,

  /// If set to `false`, the Redis instance will be accessible without authentication. Defaults to `true`.
  ///
  /// &gt; **NOTE:** `authenticationEnabled` can only be set to `false` if a `subnetId` is specified; and only works if there aren't existing instances within the subnet with `authenticationEnabled` set to `true`.
  final pulumi.Input<bool?>? authenticationEnabled,

  /// Preferred auth method to communicate to storage account used for data persistence. Possible values are `SAS` and `ManagedIdentity`.
  final pulumi.Input<String?>? dataPersistenceAuthenticationMethod,

  /// Returns the max number of connected clients at the same time.
  final pulumi.Input<int?>? maxclients,

  /// Value in megabytes reserved to accommodate for memory fragmentation. Defaults are shown below.
  final pulumi.Input<int?>? maxfragmentationmemoryReserved,

  /// The max-memory delta for this Redis instance. Defaults are shown below.
  final pulumi.Input<int?>? maxmemoryDelta,

  /// How Redis will select what to remove when `maxmemory` is reached. Defaults to `volatile-lru`.
  final pulumi.Input<String?>? maxmemoryPolicy,

  /// Value in megabytes reserved for non-cache usage e.g. failover. Defaults are shown below.
  final pulumi.Input<int?>? maxmemoryReserved,

  /// Keyspace notifications allows clients to subscribe to Pub/Sub channels in order to receive events affecting the Redis data set in some way. [Reference](https://redis.io/topics/notifications#configuration)
  final pulumi.Input<String?>? notifyKeyspaceEvents,

  /// Is Backup Enabled? Only supported on Premium SKUs. Defaults to `false`.
  ///
  /// &gt; **NOTE:** If `rdbBackupEnabled` set to `true`, `rdbStorageConnectionString` must also be set.
  final pulumi.Input<bool?>? rdbBackupEnabled,

  /// The Backup Frequency in Minutes. Only supported on Premium SKUs. Possible values are: `15`, `30`, `60`, `360`, `720` and `1440`.
  final pulumi.Input<int?>? rdbBackupFrequency,

  /// The maximum number of snapshots to create as a backup. Only supported for Premium SKUs.
  final pulumi.Input<int?>? rdbBackupMaxSnapshotCount,

  /// The Connection String to the Storage Account. Only supported for Premium SKUs. In the format: `DefaultEndpointsProtocol=https;BlobEndpoint=${azurerm_storage_account.example.primary_blob_endpoint};AccountName=${azurerm_storage_account.example.name};AccountKey=${azurerm_storage_account.example.primary_access_key}`.
  ///
  /// &gt; **NOTE:** There's a bug in the Redis API where the original storage connection string isn't being returned, which [is being tracked in this issue](https://github.com/Azure/azure-rest-api-specs/issues/3037). In the interim you can use [the `ignoreChanges` attribute to ignore changes to this field](https://www.pulumi.com/docs/intro/concepts/programming-model/#ignorechanges) e.g.:
  final pulumi.Input<String?>? rdbStorageConnectionString,

  /// The ID of the Subscription containing the Storage Account.
  final pulumi.Input<String?>? storageAccountSubscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryAuthenticationEnabled':
          ?activeDirectoryAuthenticationEnabled,
      'aofBackupEnabled': ?aofBackupEnabled,
      'aofStorageConnectionString0': ?aofStorageConnectionString0,
      'aofStorageConnectionString1': ?aofStorageConnectionString1,
      'authenticationEnabled': ?authenticationEnabled,
      'dataPersistenceAuthenticationMethod':
          ?dataPersistenceAuthenticationMethod,
      'maxclients': ?maxclients,
      'maxfragmentationmemoryReserved': ?maxfragmentationmemoryReserved,
      'maxmemoryDelta': ?maxmemoryDelta,
      'maxmemoryPolicy': ?maxmemoryPolicy,
      'maxmemoryReserved': ?maxmemoryReserved,
      'notifyKeyspaceEvents': ?notifyKeyspaceEvents,
      'rdbBackupEnabled': ?rdbBackupEnabled,
      'rdbBackupFrequency': ?rdbBackupFrequency,
      'rdbBackupMaxSnapshotCount': ?rdbBackupMaxSnapshotCount,
      'rdbStorageConnectionString': ?rdbStorageConnectionString,
      'storageAccountSubscriptionId': ?storageAccountSubscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['activeDirectoryAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      aofBackupEnabled: pulumi.decodeOptionalInput(
        map['aofBackupEnabled'],
        pulumi.decodeBool,
      ),
      aofStorageConnectionString0: pulumi.decodeOptionalInput(
        map['aofStorageConnectionString0'],
        pulumi.decodeString,
      ),
      aofStorageConnectionString1: pulumi.decodeOptionalInput(
        map['aofStorageConnectionString1'],
        pulumi.decodeString,
      ),
      authenticationEnabled: pulumi.decodeOptionalInput(
        map['authenticationEnabled'],
        pulumi.decodeBool,
      ),
      dataPersistenceAuthenticationMethod: pulumi.decodeOptionalInput(
        map['dataPersistenceAuthenticationMethod'],
        pulumi.decodeString,
      ),
      maxclients: pulumi.decodeOptionalInput(
        map['maxclients'],
        pulumi.decodeInt,
      ),
      maxfragmentationmemoryReserved: pulumi.decodeOptionalInput(
        map['maxfragmentationmemoryReserved'],
        pulumi.decodeInt,
      ),
      maxmemoryDelta: pulumi.decodeOptionalInput(
        map['maxmemoryDelta'],
        pulumi.decodeInt,
      ),
      maxmemoryPolicy: pulumi.decodeOptionalInput(
        map['maxmemoryPolicy'],
        pulumi.decodeString,
      ),
      maxmemoryReserved: pulumi.decodeOptionalInput(
        map['maxmemoryReserved'],
        pulumi.decodeInt,
      ),
      notifyKeyspaceEvents: pulumi.decodeOptionalInput(
        map['notifyKeyspaceEvents'],
        pulumi.decodeString,
      ),
      rdbBackupEnabled: pulumi.decodeOptionalInput(
        map['rdbBackupEnabled'],
        pulumi.decodeBool,
      ),
      rdbBackupFrequency: pulumi.decodeOptionalInput(
        map['rdbBackupFrequency'],
        pulumi.decodeInt,
      ),
      rdbBackupMaxSnapshotCount: pulumi.decodeOptionalInput(
        map['rdbBackupMaxSnapshotCount'],
        pulumi.decodeInt,
      ),
      rdbStorageConnectionString: pulumi.decodeOptionalInput(
        map['rdbStorageConnectionString'],
        pulumi.decodeString,
      ),
      storageAccountSubscriptionId: pulumi.decodeOptionalInput(
        map['storageAccountSubscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
