// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolMountAzureBlobFileSystem({
  /// The Azure Storage Account key. This property is mutually exclusive with both `sasKey` and `identityId`; exactly one must be specified.
  final pulumi.Input<String?>? accountKey,

  /// The Azure Storage Account name.
  required final pulumi.Input<String> accountName,

  /// Additional command line options to pass to the mount command. These are 'net use' options in Windows and 'mount' options in Linux.
  final pulumi.Input<String?>? blobfuseOptions,

  /// The Azure Blob Storage Container name.
  required final pulumi.Input<String> containerName,

  /// The ARM resource id of the user assigned identity. This property is mutually exclusive with both `accountKey` and `sasKey`; exactly one must be specified.
  final pulumi.Input<String?>? identityId,

  /// The relative path on compute node where the file system will be mounted All file systems are mounted relative to the Batch mounts directory, accessible via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
  required final pulumi.Input<String> relativeMountPath,

  /// The Azure Storage SAS token. This property is mutually exclusive with both `accountKey` and `identityId`; exactly one must be specified.
  final pulumi.Input<String?>? sasKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': accountName,
      'blobfuseOptions': ?blobfuseOptions,
      'containerName': containerName,
      'identityId': ?identityId,
      'relativeMountPath': relativeMountPath,
      'sasKey': ?sasKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      blobfuseOptions: pulumi.decodeOptionalInput(
        map['blobfuseOptions'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      relativeMountPath: pulumi.decodeInput(
        map['relativeMountPath'],
        pulumi.decodeString,
      ),
      sasKey: pulumi.decodeOptionalInput(map['sasKey'], pulumi.decodeString),
    );
  }
}
