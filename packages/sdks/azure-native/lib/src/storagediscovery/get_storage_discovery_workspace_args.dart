// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagediscovery_get_storage_discovery_workspace_args_doc}
/// Arguments for getStorageDiscoveryWorkspace.
/// {@endtemplate}
/// {@macro pulumi_storagediscovery_get_storage_discovery_workspace_args_doc}
class const GetStorageDiscoveryWorkspaceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the StorageDiscoveryWorkspace
  required final pulumi.Input<String> storageDiscoveryWorkspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageDiscoveryWorkspaceName': storageDiscoveryWorkspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageDiscoveryWorkspaceName: pulumi.decodeInput(
        map['storageDiscoveryWorkspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
