// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolStartTaskResourceFile({
  /// The storage container name in the auto storage account.
  required final pulumi.Input<String> autoStorageContainerName,

  /// The blob prefix used when downloading blobs from an Azure Storage container.
  required final pulumi.Input<String> blobPrefix,

  /// The file permission mode attribute represented as a string in octal format (e.g. `"0644"`).
  required final pulumi.Input<String> fileMode,

  /// The location on the compute node to which to download the file, relative to the task's working directory. If the `httpUrl` property is specified, the `filePath` is required and describes the path which the file will be downloaded to, including the filename. Otherwise, if the `autoStorageContainerName` or `storageContainerUrl` property is specified.
  required final pulumi.Input<String> filePath,

  /// The URL of the file to download. If the URL is Azure Blob Storage, it must be readable using anonymous access.
  required final pulumi.Input<String> httpUrl,

  /// The URL of the blob container within Azure Blob Storage.
  required final pulumi.Input<String> storageContainerUrl,

  /// The reference to the user assigned identity to use to access an Azure Container Registry instead of username and password.
  required final pulumi.Input<String> userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoStorageContainerName': autoStorageContainerName,
      'blobPrefix': blobPrefix,
      'fileMode': fileMode,
      'filePath': filePath,
      'httpUrl': httpUrl,
      'storageContainerUrl': storageContainerUrl,
      'userAssignedIdentityId': userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoStorageContainerName: pulumi.decodeInput(
        map['autoStorageContainerName'],
        pulumi.decodeString,
      ),
      blobPrefix: pulumi.decodeInput(map['blobPrefix'], pulumi.decodeString),
      fileMode: pulumi.decodeInput(map['fileMode'], pulumi.decodeString),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      httpUrl: pulumi.decodeInput(map['httpUrl'], pulumi.decodeString),
      storageContainerUrl: pulumi.decodeInput(
        map['storageContainerUrl'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
