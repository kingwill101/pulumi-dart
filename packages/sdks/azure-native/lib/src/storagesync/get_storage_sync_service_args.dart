// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_get_storage_sync_service_args_doc}
/// Arguments for getStorageSyncService.
/// {@endtemplate}
/// {@macro pulumi_storagesync_get_storage_sync_service_args_doc}
class const GetStorageSyncServiceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageSyncServiceName': storageSyncServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
