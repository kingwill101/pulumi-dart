// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolMountAzureFileShare({
  /// The Azure Storage Account key.
  required final pulumi.Input<String> accountKey,

  /// The Batch Account name associated with the Batch pool.
  required final pulumi.Input<String> accountName,

  /// The Azure Files URL. This is of the form 'https://{account}.file.core.windows.net/'.
  required final pulumi.Input<String> azureFileUrl,

  /// Additional command line options to pass to the mount command. These are 'net use' options in Windows and 'mount' options in Linux.
  required final pulumi.Input<String> mountOptions,

  /// The relative path on compute node where the file system will be mounted All file systems are mounted relative to the Batch mounts directory, accessible via the `AZ_BATCH_NODE_MOUNTS_DIR` environment variable.
  required final pulumi.Input<String> relativeMountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': accountKey,
      'accountName': accountName,
      'azureFileUrl': azureFileUrl,
      'mountOptions': mountOptions,
      'relativeMountPath': relativeMountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeInput(map['accountKey'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      azureFileUrl: pulumi.decodeInput(
        map['azureFileUrl'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      relativeMountPath: pulumi.decodeInput(
        map['relativeMountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
