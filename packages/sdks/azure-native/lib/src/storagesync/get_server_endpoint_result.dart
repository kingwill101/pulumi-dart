// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_endpoint_cloud_tiering_status_response.dart';
import 'server_endpoint_provisioning_status_response.dart';
import 'server_endpoint_recall_status_response.dart';
import 'server_endpoint_sync_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getServerEndpoint.
class GetServerEndpointResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Cloud Tiering.
  final String? cloudTiering;

  /// Cloud tiering status. Only populated if cloud tiering is enabled.
  final ServerEndpointCloudTieringStatusResponse? cloudTieringStatus;

  /// Friendly Name
  final String? friendlyName;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Policy for how namespace and files are recalled during FastDr.
  final String? initialDownloadPolicy;

  /// Policy for how the initial upload sync session is performed.
  final String? initialUploadPolicy;

  /// Resource Last Operation Name
  final String? lastOperationName;

  /// ServerEndpoint lastWorkflowId
  final String? lastWorkflowId;

  /// Policy for enabling follow-the-sun business models: link local cache to cloud behavior to pre-populate before local access.
  final String? localCacheMode;

  /// The name of the resource
  final String? name;

  /// Offline data transfer
  final String? offlineDataTransfer;

  /// Offline data transfer share name
  final String? offlineDataTransferShareName;

  /// Offline data transfer storage account resource ID
  final String? offlineDataTransferStorageAccountResourceId;

  /// Offline data transfer storage account tenant ID
  final String? offlineDataTransferStorageAccountTenantId;

  /// ServerEndpoint Provisioning State
  final String? provisioningState;

  /// Recall status. Only populated if cloud tiering is enabled.
  final ServerEndpointRecallStatusResponse? recallStatus;

  /// Server Endpoint provisioning status
  final ServerEndpointProvisioningStatusResponse?
  serverEndpointProvisioningStatus;

  /// Server Local path.
  final String? serverLocalPath;

  /// Server name
  final String? serverName;

  /// Server Resource Id.
  final String? serverResourceId;

  /// Server Endpoint sync status
  final ServerEndpointSyncStatusResponse? syncStatus;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Tier files older than days.
  final int? tierFilesOlderThanDays;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Level of free space to be maintained by Cloud Tiering if it is enabled.
  final int? volumeFreeSpacePercent;

  /// Creates a new [GetServerEndpointResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cloudTiering] Cloud Tiering.
  /// [cloudTieringStatus] Cloud tiering status. Only populated if cloud tiering is enabled.
  /// [friendlyName] Friendly Name
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [initialDownloadPolicy] Policy for how namespace and files are recalled during FastDr.
  /// [initialUploadPolicy] Policy for how the initial upload sync session is performed.
  /// [lastOperationName] Resource Last Operation Name
  /// [lastWorkflowId] ServerEndpoint lastWorkflowId
  /// [localCacheMode] Policy for enabling follow-the-sun business models: link local cache to cloud behavior to pre-populate before local access.
  /// [name] The name of the resource
  /// [offlineDataTransfer] Offline data transfer
  /// [offlineDataTransferShareName] Offline data transfer share name
  /// [offlineDataTransferStorageAccountResourceId] Offline data transfer storage account resource ID
  /// [offlineDataTransferStorageAccountTenantId] Offline data transfer storage account tenant ID
  /// [provisioningState] ServerEndpoint Provisioning State
  /// [recallStatus] Recall status. Only populated if cloud tiering is enabled.
  /// [serverEndpointProvisioningStatus] Server Endpoint provisioning status
  /// [serverLocalPath] Server Local path.
  /// [serverName] Server name
  /// [serverResourceId] Server Resource Id.
  /// [syncStatus] Server Endpoint sync status
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tierFilesOlderThanDays] Tier files older than days.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [volumeFreeSpacePercent] Level of free space to be maintained by Cloud Tiering if it is enabled.
  new({
    this.azureApiVersion,
    this.cloudTiering,
    this.cloudTieringStatus,
    this.friendlyName,
    this.id,
    String? initialDownloadPolicy,
    String? initialUploadPolicy,
    this.lastOperationName,
    this.lastWorkflowId,
    String? localCacheMode,
    this.name,
    this.offlineDataTransfer,
    this.offlineDataTransferShareName,
    this.offlineDataTransferStorageAccountResourceId,
    this.offlineDataTransferStorageAccountTenantId,
    this.provisioningState,
    this.recallStatus,
    this.serverEndpointProvisioningStatus,
    this.serverLocalPath,
    this.serverName,
    this.serverResourceId,
    this.syncStatus,
    this.systemData,
    this.tierFilesOlderThanDays,
    this.type,
    this.volumeFreeSpacePercent,
  }) : initialDownloadPolicy =
           initialDownloadPolicy ?? 'NamespaceThenModifiedFiles',
       initialUploadPolicy = initialUploadPolicy ?? 'Merge',
       localCacheMode = localCacheMode ?? 'UpdateLocallyCachedFiles';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cloudTiering': ?cloudTiering,
      'cloudTieringStatus': ?cloudTieringStatus?.toMap(),
      'friendlyName': ?friendlyName,
      'id': ?id,
      'initialDownloadPolicy': ?initialDownloadPolicy,
      'initialUploadPolicy': ?initialUploadPolicy,
      'lastOperationName': ?lastOperationName,
      'lastWorkflowId': ?lastWorkflowId,
      'localCacheMode': ?localCacheMode,
      'name': ?name,
      'offlineDataTransfer': ?offlineDataTransfer,
      'offlineDataTransferShareName': ?offlineDataTransferShareName,
      'offlineDataTransferStorageAccountResourceId':
          ?offlineDataTransferStorageAccountResourceId,
      'offlineDataTransferStorageAccountTenantId':
          ?offlineDataTransferStorageAccountTenantId,
      'provisioningState': ?provisioningState,
      'recallStatus': ?recallStatus?.toMap(),
      'serverEndpointProvisioningStatus': ?serverEndpointProvisioningStatus
          ?.toMap(),
      'serverLocalPath': ?serverLocalPath,
      'serverName': ?serverName,
      'serverResourceId': ?serverResourceId,
      'syncStatus': ?syncStatus?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tierFilesOlderThanDays': ?tierFilesOlderThanDays,
      'type': ?type,
      'volumeFreeSpacePercent': ?volumeFreeSpacePercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudTiering: pulumi.decodeOptional(
        map['cloudTiering'],
        pulumi.decodeString,
      ),
      cloudTieringStatus: pulumi.decodeNullableObject(
        map['cloudTieringStatus'],
        ServerEndpointCloudTieringStatusResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initialDownloadPolicy: pulumi.decodeOptional(
        map['initialDownloadPolicy'],
        pulumi.decodeString,
      ),
      initialUploadPolicy: pulumi.decodeOptional(
        map['initialUploadPolicy'],
        pulumi.decodeString,
      ),
      lastOperationName: pulumi.decodeOptional(
        map['lastOperationName'],
        pulumi.decodeString,
      ),
      lastWorkflowId: pulumi.decodeOptional(
        map['lastWorkflowId'],
        pulumi.decodeString,
      ),
      localCacheMode: pulumi.decodeOptional(
        map['localCacheMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offlineDataTransfer: pulumi.decodeOptional(
        map['offlineDataTransfer'],
        pulumi.decodeString,
      ),
      offlineDataTransferShareName: pulumi.decodeOptional(
        map['offlineDataTransferShareName'],
        pulumi.decodeString,
      ),
      offlineDataTransferStorageAccountResourceId: pulumi.decodeOptional(
        map['offlineDataTransferStorageAccountResourceId'],
        pulumi.decodeString,
      ),
      offlineDataTransferStorageAccountTenantId: pulumi.decodeOptional(
        map['offlineDataTransferStorageAccountTenantId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recallStatus: pulumi.decodeNullableObject(
        map['recallStatus'],
        ServerEndpointRecallStatusResponse.fromMap,
      ),
      serverEndpointProvisioningStatus: pulumi.decodeNullableObject(
        map['serverEndpointProvisioningStatus'],
        ServerEndpointProvisioningStatusResponse.fromMap,
      ),
      serverLocalPath: pulumi.decodeOptional(
        map['serverLocalPath'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      serverResourceId: pulumi.decodeOptional(
        map['serverResourceId'],
        pulumi.decodeString,
      ),
      syncStatus: pulumi.decodeNullableObject(
        map['syncStatus'],
        ServerEndpointSyncStatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tierFilesOlderThanDays: pulumi.decodeOptional(
        map['tierFilesOlderThanDays'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumeFreeSpacePercent: pulumi.decodeOptional(
        map['volumeFreeSpacePercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
