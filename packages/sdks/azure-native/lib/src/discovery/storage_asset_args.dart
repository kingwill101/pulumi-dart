// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_asset_properties.dart';

/// {@template pulumi_discovery_storage_asset_args_doc}
/// The set of arguments for StorageAsset.
/// {@endtemplate}
/// {@macro pulumi_discovery_storage_asset_args_doc}
class const StorageAssetArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<StorageAssetProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the StorageAsset
  final pulumi.Input<String?>? storageAssetName,

  /// The name of the StorageContainer
  required final pulumi.Input<String> storageContainerName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAssetProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storageAssetName': ?storageAssetName,
      'storageContainerName': storageContainerName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        StorageAssetProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAssetName: pulumi.decodeOptionalInput(
        map['storageAssetName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
