// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_mount_azure_blob_file_system.dart';
import 'get_pool_mount_azure_file_share.dart';
import 'get_pool_mount_cifs_mount.dart';
import 'get_pool_mount_nfs_mount.dart';

class const GetPoolMount({
  /// A `azureBlobFileSystem` block defined as below.
  final pulumi.Input<List<GetPoolMountAzureBlobFileSystem>?>?
  azureBlobFileSystems,

  /// A `azureFileShare` block defined as below.
  final pulumi.Input<List<GetPoolMountAzureFileShare>?>? azureFileShares,

  /// A `cifsMount` block defined as below.
  required final pulumi.Input<List<GetPoolMountCifsMount>> cifsMounts,

  /// A `nfsMount` block defined as below.
  required final pulumi.Input<List<GetPoolMountNfsMount>> nfsMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobFileSystems':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPoolMountAzureBlobFileSystem>,
            List<Map<String, dynamic>>
          >(
            azureBlobFileSystems,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolMountAzureBlobFileSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureFileShares':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPoolMountAzureFileShare>,
            List<Map<String, dynamic>>
          >(
            azureFileShares,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolMountAzureFileShare,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cifsMounts':
          pulumi.Input.mapInputValue<
            List<GetPoolMountCifsMount>,
            List<Map<String, dynamic>>
          >(
            cifsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolMountCifsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfsMounts':
          pulumi.Input.mapInputValue<
            List<GetPoolMountNfsMount>,
            List<Map<String, dynamic>>
          >(
            nfsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolMountNfsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobFileSystems: pulumi.decodeOptionalInput(
        map['azureBlobFileSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolMountAzureBlobFileSystem.fromMap,
        ),
      ),
      azureFileShares: pulumi.decodeOptionalInput(
        map['azureFileShares'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolMountAzureFileShare.fromMap),
      ),
      cifsMounts: pulumi.decodeInput(
        map['cifsMounts'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolMountCifsMount.fromMap),
      ),
      nfsMounts: pulumi.decodeInput(
        map['nfsMounts'],
        (value) => pulumi.decodeObjectList(value, GetPoolMountNfsMount.fromMap),
      ),
    );
  }
}
