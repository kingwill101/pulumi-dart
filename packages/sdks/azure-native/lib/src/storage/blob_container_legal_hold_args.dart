// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_blob_container_legal_hold_args_doc}
/// The set of arguments for BlobContainerLegalHold.
/// {@endtemplate}
/// {@macro pulumi_storage_blob_container_legal_hold_args_doc}
class const BlobContainerLegalHoldArgs({
  /// Name of the Storage Account.
  required final pulumi.Input<String> accountName,

  /// When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining legal hold protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted.
  final pulumi.Input<bool?>? allowProtectedAppendWritesAll,

  /// Name of the Blob Container.
  required final pulumi.Input<String> containerName,

  /// Name of the resource group that contains the storage account.
  required final pulumi.Input<String> resourceGroupName,

  /// List of legal hold tags. Each tag should be 3 to 23 alphanumeric characters and is normalized to lower case at SRP.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'containerName': containerName,
      'resourceGroupName': resourceGroupName,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      allowProtectedAppendWritesAll: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWritesAll'],
        pulumi.decodeBool,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
