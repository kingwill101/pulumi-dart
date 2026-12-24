// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_mount_azure_blob_file_system.dart';
import 'pool_mount_azure_file_share.dart';
import 'pool_mount_cifs_mount.dart';
import 'pool_mount_nfs_mount.dart';

class const PoolMount({
  /// A `azureBlobFileSystem` block defined as below.
  final pulumi.Input<PoolMountAzureBlobFileSystem?>? azureBlobFileSystem,

  /// A `azureFileShare` block defined as below.
  final pulumi.Input<List<PoolMountAzureFileShare>?>? azureFileShares,

  /// A `cifsMount` block defined as below.
  final pulumi.Input<List<PoolMountCifsMount>?>? cifsMounts,

  /// A `nfsMount` block defined as below.
  final pulumi.Input<List<PoolMountNfsMount>?>? nfsMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobFileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            PoolMountAzureBlobFileSystem,
            Map<String, dynamic>
          >(azureBlobFileSystem, (value) => value.toMap()),
      'azureFileShares':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolMountAzureFileShare>,
            List<Map<String, dynamic>>
          >(
            azureFileShares,
            (value) =>
                pulumi.Input.encodeList<
                  PoolMountAzureFileShare,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cifsMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolMountCifsMount>,
            List<Map<String, dynamic>>
          >(
            cifsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  PoolMountCifsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfsMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolMountNfsMount>,
            List<Map<String, dynamic>>
          >(
            nfsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  PoolMountNfsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobFileSystem: pulumi.decodeOptionalObjectInput(
        map['azureBlobFileSystem'],
        PoolMountAzureBlobFileSystem.fromMap,
      ),
      azureFileShares: pulumi.decodeOptionalInput(
        map['azureFileShares'],
        (value) =>
            pulumi.decodeObjectList(value, PoolMountAzureFileShare.fromMap),
      ),
      cifsMounts: pulumi.decodeOptionalInput(
        map['cifsMounts'],
        (value) => pulumi.decodeObjectList(value, PoolMountCifsMount.fromMap),
      ),
      nfsMounts: pulumi.decodeOptionalInput(
        map['nfsMounts'],
        (value) => pulumi.decodeObjectList(value, PoolMountNfsMount.fromMap),
      ),
    );
  }
}
