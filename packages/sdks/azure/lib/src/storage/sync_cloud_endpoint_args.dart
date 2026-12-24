// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_sync_cloud_endpoint_sync_cloud_endpoint_args_doc}
/// The set of arguments for SyncCloudEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storage_sync_cloud_endpoint_sync_cloud_endpoint_args_doc}
class const SyncCloudEndpointArgs({
  /// The Storage Share name to be synchronized in this Storage Sync Cloud Endpoint. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  required final pulumi.Input<String> fileShareName,

  /// The name which should be used for this Storage Sync Cloud Endpoint. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Storage Account where the Storage Share exists. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  required final pulumi.Input<String> storageAccountId,

  /// The Tenant ID of the Storage Account where the Storage Share exists. Changing this forces a new Storage Sync Cloud Endpoint to be created. Defaults to the current tenant id.
  final pulumi.Input<String?>? storageAccountTenantId,

  /// The ID of the Storage Sync Group where this Cloud Endpoint should be created. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  required final pulumi.Input<String> storageSyncGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileShareName': fileShareName,
      'name': ?name,
      'storageAccountId': storageAccountId,
      'storageAccountTenantId': ?storageAccountTenantId,
      'storageSyncGroupId': storageSyncGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShareName: pulumi.decodeInput(
        map['fileShareName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountTenantId: pulumi.decodeOptionalInput(
        map['storageAccountTenantId'],
        pulumi.decodeString,
      ),
      storageSyncGroupId: pulumi.decodeInput(
        map['storageSyncGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
