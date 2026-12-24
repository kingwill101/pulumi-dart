// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_storage_profile_blob_csidriver.dart';
import 'managed_cluster_storage_profile_disk_csidriver.dart';
import 'managed_cluster_storage_profile_file_csidriver.dart';
import 'managed_cluster_storage_profile_snapshot_controller.dart';

/// Storage profile for the container service cluster.
class const ManagedClusterStorageProfile({
  /// AzureBlob CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileBlobCSIDriver?>? blobCSIDriver,

  /// AzureDisk CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileDiskCSIDriver?>? diskCSIDriver,

  /// AzureFile CSI Driver settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileFileCSIDriver?>? fileCSIDriver,

  /// Snapshot Controller settings for the storage profile.
  final pulumi.Input<ManagedClusterStorageProfileSnapshotController?>?
  snapshotController,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileBlobCSIDriver,
            Map<String, dynamic>
          >(blobCSIDriver, (value) => value.toMap()),
      'diskCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileDiskCSIDriver,
            Map<String, dynamic>
          >(diskCSIDriver, (value) => value.toMap()),
      'fileCSIDriver':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileFileCSIDriver,
            Map<String, dynamic>
          >(fileCSIDriver, (value) => value.toMap()),
      'snapshotController':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfileSnapshotController,
            Map<String, dynamic>
          >(snapshotController, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobCSIDriver: pulumi.decodeOptionalObjectInput(
        map['blobCSIDriver'],
        ManagedClusterStorageProfileBlobCSIDriver.fromMap,
      ),
      diskCSIDriver: pulumi.decodeOptionalObjectInput(
        map['diskCSIDriver'],
        ManagedClusterStorageProfileDiskCSIDriver.fromMap,
      ),
      fileCSIDriver: pulumi.decodeOptionalObjectInput(
        map['fileCSIDriver'],
        ManagedClusterStorageProfileFileCSIDriver.fromMap,
      ),
      snapshotController: pulumi.decodeOptionalObjectInput(
        map['snapshotController'],
        ManagedClusterStorageProfileSnapshotController.fromMap,
      ),
    );
  }
}
