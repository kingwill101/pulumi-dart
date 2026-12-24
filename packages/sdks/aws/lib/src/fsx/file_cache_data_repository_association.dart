// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_cache_data_repository_association_nf.dart';

class const FileCacheDataRepositoryAssociation({
  /// System-generated, unique ID of the data repository association.
  final pulumi.Input<String?>? associationId,

  /// Path to the S3 or NFS data repository that links to the cache.
  required final pulumi.Input<String> dataRepositoryPath,

  /// NFS exports linked with this data repository association, in the format `/exportpath1`. Configure `dataRepositoryPath` as the domain name of the NFS file system to use this argument. Not supported for S3 data repositories. Maximum of 500.
  final pulumi.Input<List<String>?>? dataRepositorySubdirectories,

  /// System-generated, unique ID of the cache.
  final pulumi.Input<String?>? fileCacheId,

  /// Path on the cache that maps 1-1 with `dataRepositoryPath`. Must begin with a forward slash and cannot overlap the cache path of another data repository association.
  required final pulumi.Input<String> fileCachePath,

  /// ID of the file system for an NFS data repository association.
  final pulumi.Input<String?>? fileSystemId,

  /// Path to the data repository on the file system.
  final pulumi.Input<String?>? fileSystemPath,

  /// Size, in mebibytes (MiB), of the data blocks used to represent imported files.
  final pulumi.Input<int?>? importedFileChunkSize,

  /// Configuration for a data repository association linked to an NFS file system. See `nfs` Block below.
  final pulumi.Input<List<FileCacheDataRepositoryAssociationNf>?>? nfs,

  /// ARN of the data repository association.
  final pulumi.Input<String?>? resourceArn,

  /// Map of tags to assign to the file cache. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': ?associationId,
      'dataRepositoryPath': dataRepositoryPath,
      'dataRepositorySubdirectories': ?dataRepositorySubdirectories,
      'fileCacheId': ?fileCacheId,
      'fileCachePath': fileCachePath,
      'fileSystemId': ?fileSystemId,
      'fileSystemPath': ?fileSystemPath,
      'importedFileChunkSize': ?importedFileChunkSize,
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileCacheDataRepositoryAssociationNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  FileCacheDataRepositoryAssociationNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceArn': ?resourceArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      dataRepositoryPath: pulumi.decodeInput(
        map['dataRepositoryPath'],
        pulumi.decodeString,
      ),
      dataRepositorySubdirectories: pulumi.decodeOptionalInput(
        map['dataRepositorySubdirectories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileCacheId: pulumi.decodeOptionalInput(
        map['fileCacheId'],
        pulumi.decodeString,
      ),
      fileCachePath: pulumi.decodeInput(
        map['fileCachePath'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      fileSystemPath: pulumi.decodeOptionalInput(
        map['fileSystemPath'],
        pulumi.decodeString,
      ),
      importedFileChunkSize: pulumi.decodeOptionalInput(
        map['importedFileChunkSize'],
        pulumi.decodeInt,
      ),
      nfs: pulumi.decodeOptionalInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheDataRepositoryAssociationNf.fromMap,
        ),
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
