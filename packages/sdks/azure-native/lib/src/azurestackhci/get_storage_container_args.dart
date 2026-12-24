// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_storage_container_args_doc}
/// Arguments for getStorageContainer.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_storage_container_args_doc}
class const GetStorageContainerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the storage container
  required final pulumi.Input<String> storageContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageContainerName': storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
