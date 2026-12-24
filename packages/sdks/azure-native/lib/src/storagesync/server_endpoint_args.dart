// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_server_endpoint_args_doc}
/// The set of arguments for ServerEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storagesync_server_endpoint_args_doc}
class ServerEndpointArgs {
  /// Cloud Tiering.
  final pulumi.Input<dynamic>? cloudTiering;

  /// Friendly Name
  final pulumi.Input<String?>? friendlyName;

  /// Policy for how namespace and files are recalled during FastDr.
  final pulumi.Input<dynamic>? initialDownloadPolicy;

  /// Policy for how the initial upload sync session is performed.
  final pulumi.Input<dynamic>? initialUploadPolicy;

  /// Policy for enabling follow-the-sun business models: link local cache to cloud behavior to pre-populate before local access.
  final pulumi.Input<dynamic>? localCacheMode;

  /// Offline data transfer
  final pulumi.Input<dynamic>? offlineDataTransfer;

  /// Offline data transfer share name
  final pulumi.Input<String?>? offlineDataTransferShareName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Name of Server Endpoint object.
  final pulumi.Input<String?>? serverEndpointName;

  /// Server Local path.
  final pulumi.Input<String?>? serverLocalPath;

  /// Server Resource Id.
  final pulumi.Input<String?>? serverResourceId;

  /// Name of Storage Sync Service resource.
  final pulumi.Input<String> storageSyncServiceName;

  /// Name of Sync Group resource.
  final pulumi.Input<String> syncGroupName;

  /// Tier files older than days.
  final pulumi.Input<int?>? tierFilesOlderThanDays;

  /// Level of free space to be maintained by Cloud Tiering if it is enabled.
  final pulumi.Input<int?>? volumeFreeSpacePercent;

  /// Creates a new [ServerEndpointArgs].
  /// [cloudTiering] Cloud Tiering.
  /// [friendlyName] Friendly Name
  /// [initialDownloadPolicy] Policy for how namespace and files are recalled during FastDr.
  /// [initialUploadPolicy] Policy for how the initial upload sync session is performed.
  /// [localCacheMode] Policy for enabling follow-the-sun business models: link local cache to cloud behavior to pre-populate before local access.
  /// [offlineDataTransfer] Offline data transfer
  /// [offlineDataTransferShareName] Offline data transfer share name
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [serverEndpointName] Name of Server Endpoint object.
  /// [serverLocalPath] Server Local path.
  /// [serverResourceId] Server Resource Id.
  /// [storageSyncServiceName] Name of Storage Sync Service resource.
  /// [syncGroupName] Name of Sync Group resource.
  /// [tierFilesOlderThanDays] Tier files older than days.
  /// [volumeFreeSpacePercent] Level of free space to be maintained by Cloud Tiering if it is enabled.
  new({
    this.cloudTiering,
    this.friendlyName,
    pulumi.Input<dynamic>? initialDownloadPolicy,
    pulumi.Input<dynamic>? initialUploadPolicy,
    pulumi.Input<dynamic>? localCacheMode,
    this.offlineDataTransfer,
    this.offlineDataTransferShareName,
    required this.resourceGroupName,
    this.serverEndpointName,
    this.serverLocalPath,
    this.serverResourceId,
    required this.storageSyncServiceName,
    required this.syncGroupName,
    pulumi.Input<int?>? tierFilesOlderThanDays,
    pulumi.Input<int?>? volumeFreeSpacePercent,
  }) : initialDownloadPolicy =
           initialDownloadPolicy ??
           pulumi.Input.fromValue('NamespaceThenModifiedFiles'),
       initialUploadPolicy =
           initialUploadPolicy ?? pulumi.Input.fromValue('Merge'),
       localCacheMode =
           localCacheMode ?? pulumi.Input.fromValue('UpdateLocallyCachedFiles'),
       tierFilesOlderThanDays =
           tierFilesOlderThanDays ?? pulumi.Input.fromValue(0),
       volumeFreeSpacePercent =
           volumeFreeSpacePercent ?? pulumi.Input.fromValue(20);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudTiering': ?cloudTiering,
      'friendlyName': ?friendlyName,
      'initialDownloadPolicy': ?initialDownloadPolicy,
      'initialUploadPolicy': ?initialUploadPolicy,
      'localCacheMode': ?localCacheMode,
      'offlineDataTransfer': ?offlineDataTransfer,
      'offlineDataTransferShareName': ?offlineDataTransferShareName,
      'resourceGroupName': resourceGroupName,
      'serverEndpointName': ?serverEndpointName,
      'serverLocalPath': ?serverLocalPath,
      'serverResourceId': ?serverResourceId,
      'storageSyncServiceName': storageSyncServiceName,
      'syncGroupName': syncGroupName,
      'tierFilesOlderThanDays': ?tierFilesOlderThanDays,
      'volumeFreeSpacePercent': ?volumeFreeSpacePercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudTiering: pulumi.decodeOptionalInput(
        map['cloudTiering'],
        (value) => value,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      initialDownloadPolicy: pulumi.decodeOptionalInput(
        map['initialDownloadPolicy'],
        (value) => value,
      ),
      initialUploadPolicy: pulumi.decodeOptionalInput(
        map['initialUploadPolicy'],
        (value) => value,
      ),
      localCacheMode: pulumi.decodeOptionalInput(
        map['localCacheMode'],
        (value) => value,
      ),
      offlineDataTransfer: pulumi.decodeOptionalInput(
        map['offlineDataTransfer'],
        (value) => value,
      ),
      offlineDataTransferShareName: pulumi.decodeOptionalInput(
        map['offlineDataTransferShareName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverEndpointName: pulumi.decodeOptionalInput(
        map['serverEndpointName'],
        pulumi.decodeString,
      ),
      serverLocalPath: pulumi.decodeOptionalInput(
        map['serverLocalPath'],
        pulumi.decodeString,
      ),
      serverResourceId: pulumi.decodeOptionalInput(
        map['serverResourceId'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
      syncGroupName: pulumi.decodeInput(
        map['syncGroupName'],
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
