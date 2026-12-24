// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_node_identity_reference_response.dart';

/// Information used to connect to an Azure Storage Container using Blobfuse.
class const AzureBlobFileSystemConfigurationResponse({
  /// This property is mutually exclusive with both sasKey and identity; exactly one must be specified.
  final pulumi.Input<String?>? accountKey,

  /// The Azure Storage Account name.
  required final pulumi.Input<String> accountName,

  /// These are 'net use' options in Windows and 'mount' options in Linux.
  final pulumi.Input<String?>? blobfuseOptions,

  /// The Azure Blob Storage Container name.
  required final pulumi.Input<String> containerName,

  /// This property is mutually exclusive with both accountKey and sasKey; exactly one must be specified.
  final pulumi.Input<ComputeNodeIdentityReferenceResponse?>? identityReference,

  /// All file systems are mounted relative to the Batch mounts directory, accessible via the AZ_BATCH_NODE_MOUNTS_DIR environment variable.
  required final pulumi.Input<String> relativeMountPath,

  /// This property is mutually exclusive with both accountKey and identity; exactly one must be specified.
  final pulumi.Input<String?>? sasKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': accountName,
      'blobfuseOptions': ?blobfuseOptions,
      'containerName': containerName,
      'identityReference':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeNodeIdentityReferenceResponse,
            Map<String, dynamic>
          >(identityReference, (value) => value.toMap()),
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
      identityReference: pulumi.decodeOptionalObjectInput(
        map['identityReference'],
        ComputeNodeIdentityReferenceResponse.fromMap,
      ),
      relativeMountPath: pulumi.decodeInput(
        map['relativeMountPath'],
        pulumi.decodeString,
      ),
      sasKey: pulumi.decodeOptionalInput(map['sasKey'], pulumi.decodeString),
    );
  }
}
