// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolStartTaskResourceFile({
  /// The storage container name in the auto storage account.
  final pulumi.Input<String?>? autoStorageContainerName,

  /// The blob prefix to use when downloading blobs from an Azure Storage container. Only the blobs whose names begin with the specified prefix will be downloaded. The property is valid only when `autoStorageContainerName` or `storageContainerUrl` is used. This prefix can be a partial filename or a subdirectory. If a prefix is not specified, all the files in the container will be downloaded.
  final pulumi.Input<String?>? blobPrefix,

  /// The file permission mode represented as a string in octal format (e.g. `"0644"`). This property applies only to files being downloaded to Linux compute nodes. It will be ignored if it is specified for a `resourceFile` which will be downloaded to a Windows node. If this property is not specified for a Linux node, then a default value of 0770 is applied to the file.
  final pulumi.Input<String?>? fileMode,

  /// The location on the compute node to which to download the file, relative to the task's working directory. If the `httpUrl` property is specified, the `filePath` is required and describes the path which the file will be downloaded to, including the filename. Otherwise, if the `autoStorageContainerName` or `storageContainerUrl` property is specified, `filePath` is optional and is the directory to download the files to. In the case where `filePath` is used as a directory, any directory structure already associated with the input data will be retained in full and appended to the specified filePath directory. The specified relative path cannot break out of the task's working directory (for example by using '..').
  final pulumi.Input<String?>? filePath,

  /// The URL of the file to download. If the URL is Azure Blob Storage, it must be readable using anonymous access; that is, the Batch service does not present any credentials when downloading the blob. There are two ways to get such a URL for a blob in Azure storage: include a Shared Access Signature (SAS) granting read permissions on the blob, or set the ACL for the blob or its container to allow public access.
  final pulumi.Input<String?>? httpUrl,

  /// The URL of the blob container within Azure Blob Storage. This URL must be readable and listable using anonymous access; that is, the Batch service does not present any credentials when downloading the blob. There are two ways to get such a URL for a blob in Azure storage: include a Shared Access Signature (SAS) granting read and list permissions on the blob, or set the ACL for the blob or its container to allow public access.
  final pulumi.Input<String?>? storageContainerUrl,

  /// An identity reference from pool's user assigned managed identity list.
  ///
  /// &gt; **Note:** Exactly one of `autoStorageContainerName`, `storageContainerUrl` and `autoUser` must be specified.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoStorageContainerName': ?autoStorageContainerName,
      'blobPrefix': ?blobPrefix,
      'fileMode': ?fileMode,
      'filePath': ?filePath,
      'httpUrl': ?httpUrl,
      'storageContainerUrl': ?storageContainerUrl,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoStorageContainerName: pulumi.decodeOptionalInput(
        map['autoStorageContainerName'],
        pulumi.decodeString,
      ),
      blobPrefix: pulumi.decodeOptionalInput(
        map['blobPrefix'],
        pulumi.decodeString,
      ),
      fileMode: pulumi.decodeOptionalInput(
        map['fileMode'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      httpUrl: pulumi.decodeOptionalInput(map['httpUrl'], pulumi.decodeString),
      storageContainerUrl: pulumi.decodeOptionalInput(
        map['storageContainerUrl'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
