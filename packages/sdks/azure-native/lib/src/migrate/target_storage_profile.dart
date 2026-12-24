// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_share_hydration_profile.dart';

/// Storage profile for the directory on the target container.
class const TargetStorageProfile({
  /// Azure file share profile for hydration of application folders not mounted on
  /// the container file system.
  final pulumi.Input<AzureFileShareHydrationProfile?>? azureFileShareProfile,

  /// Gets or sets the storage provider type on the target.
  /// Applicable when StorageProjectionType is not ContainerFileSystem.
  final pulumi.Input<dynamic>? hydrationStorageProviderType,

  /// Gets or sets the target persistent volume id.
  /// Applicable when StorageProjectionType is PersistentVolume and on using an
  /// existing PersistentVolume.
  final pulumi.Input<String?>? persistentVolumeId,

  /// Gets or sets the target storage access type.
  final pulumi.Input<dynamic>? storageAccessType,

  /// Gets or sets the target projection type.
  final pulumi.Input<dynamic>? storageProjectionType,

  /// Gets or sets the name of the projected volume on the target environment.
  final pulumi.Input<String?>? targetName,

  /// Gets or sets the storage size on the target.
  /// Applicable when StorageProjectionType is PersistentVolume and on creating a new
  /// PersistentVolume.
  final pulumi.Input<String?>? targetSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFileShareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileShareHydrationProfile,
            Map<String, dynamic>
          >(azureFileShareProfile, (value) => value.toMap()),
      'hydrationStorageProviderType': ?hydrationStorageProviderType,
      'persistentVolumeId': ?persistentVolumeId,
      'storageAccessType': ?storageAccessType,
      'storageProjectionType': ?storageProjectionType,
      'targetName': ?targetName,
      'targetSize': ?targetSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFileShareProfile: pulumi.decodeOptionalObjectInput(
        map['azureFileShareProfile'],
        AzureFileShareHydrationProfile.fromMap,
      ),
      hydrationStorageProviderType: pulumi.decodeOptionalInput(
        map['hydrationStorageProviderType'],
        (value) => value,
      ),
      persistentVolumeId: pulumi.decodeOptionalInput(
        map['persistentVolumeId'],
        pulumi.decodeString,
      ),
      storageAccessType: pulumi.decodeOptionalInput(
        map['storageAccessType'],
        (value) => value,
      ),
      storageProjectionType: pulumi.decodeOptionalInput(
        map['storageProjectionType'],
        (value) => value,
      ),
      targetName: pulumi.decodeOptionalInput(
        map['targetName'],
        pulumi.decodeString,
      ),
      targetSize: pulumi.decodeOptionalInput(
        map['targetSize'],
        pulumi.decodeString,
      ),
    );
  }
}
