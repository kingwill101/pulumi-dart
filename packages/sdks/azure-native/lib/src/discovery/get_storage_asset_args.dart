// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discovery_get_storage_asset_args_doc}
/// Arguments for getStorageAsset.
/// {@endtemplate}
/// {@macro pulumi_discovery_get_storage_asset_args_doc}
class const GetStorageAssetArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the StorageAsset
  required final pulumi.Input<String> storageAssetName,

  /// The name of the StorageContainer
  required final pulumi.Input<String> storageContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageAssetName': storageAssetName,
      'storageContainerName': storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAssetName: pulumi.decodeInput(
        map['storageAssetName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
