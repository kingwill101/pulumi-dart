// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_storage_resource_config_existing_bucket.dart';
import 'cluster_storage_resource_config_existing_filestore.dart';
import 'cluster_storage_resource_config_existing_lustre.dart';
import 'cluster_storage_resource_config_existing_nfs.dart';
import 'cluster_storage_resource_config_new_bucket.dart';
import 'cluster_storage_resource_config_new_filestore.dart';
import 'cluster_storage_resource_config_new_lustre.dart';

class const ClusterStorageResourceConfig({
  /// When set in a StorageResourceConfig, indicates that an existing
  /// [Google Cloud Storage](https://cloud.google.com/storage) bucket should be
  /// imported.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigExistingBucket?>?
  existingBucket,

  /// When set in a StorageResourceConfig, indicates that an existing
  /// [Filestore](https://cloud.google.com/filestore) instance should be imported.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigExistingFilestore?>?
  existingFilestore,

  /// When set in a StorageResourceConfig, indicates that an existing
  /// [Managed Lustre](https://cloud.google.com/products/managed-lustre) instance
  /// should be imported.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigExistingLustre?>?
  existingLustre,

  /// (Optional, Beta)
  /// When set in a StorageResourceConfig, indicates that an existing NFS
  /// share should be imported.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigExistingNfs?>? existingNfs,

  /// When set in a StorageResourceConfig, indicates that a new
  /// [Google Cloud Storage](https://cloud.google.com/storage) bucket should be
  /// created.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigNewBucket?>? newBucket,

  /// When set in a StorageResourceConfig, indicates that a new
  /// [Filestore](https://cloud.google.com/filestore) instance should be created.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigNewFilestore?>? newFilestore,

  /// When set in a StorageResourceConfig, indicates that a new
  /// [Managed Lustre](https://cloud.google.com/products/managed-lustre) instance
  /// should be created.
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigNewLustre?>? newLustre,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'existingBucket':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigExistingBucket,
            Map<String, dynamic>
          >(existingBucket, (value) => value.toMap()),
      'existingFilestore':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigExistingFilestore,
            Map<String, dynamic>
          >(existingFilestore, (value) => value.toMap()),
      'existingLustre':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigExistingLustre,
            Map<String, dynamic>
          >(existingLustre, (value) => value.toMap()),
      'existingNfs':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigExistingNfs,
            Map<String, dynamic>
          >(existingNfs, (value) => value.toMap()),
      'newBucket':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigNewBucket,
            Map<String, dynamic>
          >(newBucket, (value) => value.toMap()),
      'newFilestore':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigNewFilestore,
            Map<String, dynamic>
          >(newFilestore, (value) => value.toMap()),
      'newLustre':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigNewLustre,
            Map<String, dynamic>
          >(newLustre, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      existingBucket: pulumi.decodeOptionalObjectInput(
        map['existingBucket'],
        ClusterStorageResourceConfigExistingBucket.fromMap,
      ),
      existingFilestore: pulumi.decodeOptionalObjectInput(
        map['existingFilestore'],
        ClusterStorageResourceConfigExistingFilestore.fromMap,
      ),
      existingLustre: pulumi.decodeOptionalObjectInput(
        map['existingLustre'],
        ClusterStorageResourceConfigExistingLustre.fromMap,
      ),
      existingNfs: pulumi.decodeOptionalObjectInput(
        map['existingNfs'],
        ClusterStorageResourceConfigExistingNfs.fromMap,
      ),
      newBucket: pulumi.decodeOptionalObjectInput(
        map['newBucket'],
        ClusterStorageResourceConfigNewBucket.fromMap,
      ),
      newFilestore: pulumi.decodeOptionalObjectInput(
        map['newFilestore'],
        ClusterStorageResourceConfigNewFilestore.fromMap,
      ),
      newLustre: pulumi.decodeOptionalObjectInput(
        map['newLustre'],
        ClusterStorageResourceConfigNewLustre.fromMap,
      ),
    );
  }
}
