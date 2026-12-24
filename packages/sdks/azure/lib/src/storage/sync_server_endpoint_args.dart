// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_sync_server_endpoint_sync_server_endpoint_args_doc}
/// The set of arguments for SyncServerEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storage_sync_server_endpoint_sync_server_endpoint_args_doc}
class const SyncServerEndpointArgs({
  /// Is Cloud Tiering Enabled? Defaults to `false`.
  final pulumi.Input<bool?>? cloudTieringEnabled,

  /// Specifies how the server initially downloads the Azure file share data. Valid Values includes `NamespaceThenModifiedFiles`, `NamespaceOnly`, and `AvoidTieredFiles`. Defaults to `NamespaceThenModifiedFiles`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? initialDownloadPolicy,

  /// Specifies how to handle the local cache. Valid Values include `UpdateLocallyCachedFiles` and `DownloadNewAndModifiedFiles`. Defaults to `UpdateLocallyCachedFiles`.
  final pulumi.Input<String?>? localCacheMode,

  /// The name which should be used for this Storage Sync. Changing this forces a new Storage Sync Server Endpoint to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Registered Server that will be associate with the Storage Sync Server Endpoint. Changing this forces a new Storage Sync Server Endpoint to be created.
  ///
  /// &gt; **Note:** The target server must already be registered with the parent `azure.storage.Sync` prior to creating this endpoint. For more information on registering a server see the [Microsoft documentation](https://learn.microsoft.com/azure/storage/file-sync/file-sync-server-registration)
  required final pulumi.Input<String> registeredServerId,

  /// The path on the Windows Server to be synced to the Azure file share. Changing this forces a new Storage Sync Server Endpoint to be created.
  required final pulumi.Input<String> serverLocalPath,

  /// The ID of the Storage Sync Group where the Storage Sync Server Endpoint should exist. Changing this forces a new Storage Sync Server Endpoint to be created.
  required final pulumi.Input<String> storageSyncGroupId,

  /// Files older than the specified age will be tiered to the cloud.
  final pulumi.Input<int?>? tierFilesOlderThanDays,

  /// What percentage of free space on the volume should be preserved? Defaults to `20`.
  final pulumi.Input<int?>? volumeFreeSpacePercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudTieringEnabled': ?cloudTieringEnabled,
      'initialDownloadPolicy': ?initialDownloadPolicy,
      'localCacheMode': ?localCacheMode,
      'name': ?name,
      'registeredServerId': registeredServerId,
      'serverLocalPath': serverLocalPath,
      'storageSyncGroupId': storageSyncGroupId,
      'tierFilesOlderThanDays': ?tierFilesOlderThanDays,
      'volumeFreeSpacePercent': ?volumeFreeSpacePercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudTieringEnabled: pulumi.decodeOptionalInput(
        map['cloudTieringEnabled'],
        pulumi.decodeBool,
      ),
      initialDownloadPolicy: pulumi.decodeOptionalInput(
        map['initialDownloadPolicy'],
        pulumi.decodeString,
      ),
      localCacheMode: pulumi.decodeOptionalInput(
        map['localCacheMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      registeredServerId: pulumi.decodeInput(
        map['registeredServerId'],
        pulumi.decodeString,
      ),
      serverLocalPath: pulumi.decodeInput(
        map['serverLocalPath'],
        pulumi.decodeString,
      ),
      storageSyncGroupId: pulumi.decodeInput(
        map['storageSyncGroupId'],
        pulumi.decodeString,
      ),
      tierFilesOlderThanDays: pulumi.decodeOptionalInput(
        map['tierFilesOlderThanDays'],
        pulumi.decodeInt,
      ),
      volumeFreeSpacePercent: pulumi.decodeOptionalInput(
        map['volumeFreeSpacePercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
