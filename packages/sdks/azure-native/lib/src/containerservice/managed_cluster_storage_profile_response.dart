// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_storage_profile_blob_csidriver_response.dart';
import 'managed_cluster_storage_profile_disk_csidriver_response.dart';
import 'managed_cluster_storage_profile_file_csidriver_response.dart';
import 'managed_cluster_storage_profile_snapshot_controller_response.dart';

/// Storage profile for the container service cluster.
class const ManagedClusterStorageProfileResponse({
  /// AzureBlob CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileBlobCSIDriverResponse?>?
  blobCSIDriver,

  /// AzureDisk CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileDiskCSIDriverResponse?>?
  diskCSIDriver,

  /// AzureFile CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileFileCSIDriverResponse?>?
  fileCSIDriver,

  /// Snapshot Controller settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileSnapshotControllerResponse?>?
  snapshotController,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileBlobCSIDriverResponse,
            Map<String, dynamic>
          >(blobCSIDriver, (value) => value.toMap()),
      'diskCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileDiskCSIDriverResponse,
            Map<String, dynamic>
          >(diskCSIDriver, (value) => value.toMap()),
      'fileCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileFileCSIDriverResponse,
            Map<String, dynamic>
          >(fileCSIDriver, (value) => value.toMap()),
      'snapshotController':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileSnapshotControllerResponse,
            Map<String, dynamic>
          >(snapshotController, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobCSIDriver: pulumi.decodeOptionalObjectInput(
        map['blobCSIDriver'],
        ManagedClusterStorageProfileBlobCSIDriverResponse.fromMap,
      ),
      diskCSIDriver: pulumi.decodeOptionalObjectInput(
        map['diskCSIDriver'],
        ManagedClusterStorageProfileDiskCSIDriverResponse.fromMap,
      ),
      fileCSIDriver: pulumi.decodeOptionalObjectInput(
        map['fileCSIDriver'],
        ManagedClusterStorageProfileFileCSIDriverResponse.fromMap,
      ),
      snapshotController: pulumi.decodeOptionalObjectInput(
        map['snapshotController'],
        ManagedClusterStorageProfileSnapshotControllerResponse.fromMap,
      ),
    );
  }
}
