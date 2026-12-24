// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCacheRedisConfiguration({
  /// Specifies if Microsoft Entra (AAD) authentication is enabled.
  required final pulumi.Input<bool> activeDirectoryAuthenticationEnabled,
  required final pulumi.Input<bool> aofBackupEnabled,
  required final pulumi.Input<String> aofStorageConnectionString0,
  required final pulumi.Input<String> aofStorageConnectionString1,
  required final pulumi.Input<bool> authenticationEnabled,
  required final pulumi.Input<String> dataPersistenceAuthenticationMethod,
  required final pulumi.Input<int> maxclients,

  /// Value in megabytes reserved to accommodate for memory fragmentation.
  required final pulumi.Input<int> maxfragmentationmemoryReserved,

  /// The max-memory delta for this Redis instance.
  required final pulumi.Input<int> maxmemoryDelta,

  /// How Redis will select what to remove when `maxmemory` is reached.
  required final pulumi.Input<String> maxmemoryPolicy,

  /// The value in megabytes reserved for non-cache usage e.g. failover
  required final pulumi.Input<int> maxmemoryReserved,
  required final pulumi.Input<String> notifyKeyspaceEvents,

  /// Is Backup Enabled? Only supported on Premium SKUs.
  required final pulumi.Input<bool> rdbBackupEnabled,

  /// The Backup Frequency in Minutes. Only supported on Premium SKUs.
  required final pulumi.Input<int> rdbBackupFrequency,

  /// The maximum number of snapshots that can be created as a backup.
  required final pulumi.Input<int> rdbBackupMaxSnapshotCount,

  /// The Connection String to the Storage Account. Only supported for Premium SKUs.
  required final pulumi.Input<String> rdbStorageConnectionString,

  /// The ID of the Subscription containing the Storage Account.
  required final pulumi.Input<String> storageAccountSubscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryAuthenticationEnabled':
          activeDirectoryAuthenticationEnabled,
      'aofBackupEnabled': aofBackupEnabled,
      'aofStorageConnectionString0': aofStorageConnectionString0,
      'aofStorageConnectionString1': aofStorageConnectionString1,
      'authenticationEnabled': authenticationEnabled,
      'dataPersistenceAuthenticationMethod':
          dataPersistenceAuthenticationMethod,
      'maxclients': maxclients,
      'maxfragmentationmemoryReserved': maxfragmentationmemoryReserved,
      'maxmemoryDelta': maxmemoryDelta,
      'maxmemoryPolicy': maxmemoryPolicy,
      'maxmemoryReserved': maxmemoryReserved,
      'notifyKeyspaceEvents': notifyKeyspaceEvents,
      'rdbBackupEnabled': rdbBackupEnabled,
      'rdbBackupFrequency': rdbBackupFrequency,
      'rdbBackupMaxSnapshotCount': rdbBackupMaxSnapshotCount,
      'rdbStorageConnectionString': rdbStorageConnectionString,
      'storageAccountSubscriptionId': storageAccountSubscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryAuthenticationEnabled: pulumi.decodeInput(
        map['activeDirectoryAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      aofBackupEnabled: pulumi.decodeInput(
        map['aofBackupEnabled'],
        pulumi.decodeBool,
      ),
      aofStorageConnectionString0: pulumi.decodeInput(
        map['aofStorageConnectionString0'],
        pulumi.decodeString,
      ),
      aofStorageConnectionString1: pulumi.decodeInput(
        map['aofStorageConnectionString1'],
        pulumi.decodeString,
      ),
      authenticationEnabled: pulumi.decodeInput(
        map['authenticationEnabled'],
        pulumi.decodeBool,
      ),
      dataPersistenceAuthenticationMethod: pulumi.decodeInput(
        map['dataPersistenceAuthenticationMethod'],
        pulumi.decodeString,
      ),
      maxclients: pulumi.decodeInput(map['maxclients'], pulumi.decodeInt),
      maxfragmentationmemoryReserved: pulumi.decodeInput(
        map['maxfragmentationmemoryReserved'],
        pulumi.decodeInt,
      ),
      maxmemoryDelta: pulumi.decodeInput(
        map['maxmemoryDelta'],
        pulumi.decodeInt,
      ),
      maxmemoryPolicy: pulumi.decodeInput(
        map['maxmemoryPolicy'],
        pulumi.decodeString,
      ),
      maxmemoryReserved: pulumi.decodeInput(
        map['maxmemoryReserved'],
        pulumi.decodeInt,
      ),
      notifyKeyspaceEvents: pulumi.decodeInput(
        map['notifyKeyspaceEvents'],
        pulumi.decodeString,
      ),
      rdbBackupEnabled: pulumi.decodeInput(
        map['rdbBackupEnabled'],
        pulumi.decodeBool,
      ),
      rdbBackupFrequency: pulumi.decodeInput(
        map['rdbBackupFrequency'],
        pulumi.decodeInt,
      ),
      rdbBackupMaxSnapshotCount: pulumi.decodeInput(
        map['rdbBackupMaxSnapshotCount'],
        pulumi.decodeInt,
      ),
      rdbStorageConnectionString: pulumi.decodeInput(
        map['rdbStorageConnectionString'],
        pulumi.decodeString,
      ),
      storageAccountSubscriptionId: pulumi.decodeInput(
        map['storageAccountSubscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
