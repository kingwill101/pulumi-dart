// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_access_tier.dart';
import 'blob_type.dart';

/// {@template pulumi_storage_blob_args_doc}
/// The set of arguments for Blob.
/// {@endtemplate}
/// {@macro pulumi_storage_blob_args_doc}
class BlobArgs {
  /// The access tier of the storage blob. Only supported for standard storage accounts, not premium.
  final pulumi.Input<BlobAccessTier?>? accessTier;

  /// Specifies the storage account in which to create the storage container.
  final pulumi.Input<String> accountName;

  /// The name of the storage blob. Must be unique within the storage container the blob is located. If this property is not specified it will be set to the name of the resource.
  final pulumi.Input<String?>? blobName;

  /// The name of the storage container in which this blob should be created.
  final pulumi.Input<String> containerName;

  /// The MD5 sum of the blob contents, base64-encoded. Cannot be defined if blob type is Append.
  final pulumi.Input<String?>? contentMd5;

  /// The content type of the storage blob. Defaults to `application/octet-stream`.
  final pulumi.Input<String?>? contentType;

  /// A map of custom blob metadata.
  final pulumi.Input<Map<String, String>?>? metadata;

  /// The name of the resource group within the user's subscription.
  final pulumi.Input<String> resourceGroupName;

  /// An asset to copy to the blob contents. This field cannot be specified for Append blobs.
  final pulumi.Input<dynamic>? source;

  /// The type of the storage blob to be created. Defaults to 'Block'.
  final pulumi.Input<BlobType?>? type;

  /// Creates a new [BlobArgs].
  /// [accessTier] The access tier of the storage blob. Only supported for standard storage accounts, not premium.
  /// [accountName] Specifies the storage account in which to create the storage container.
  /// [blobName] The name of the storage blob. Must be unique within the storage container the blob is located. If this property is not specified it will be set to the name of the resource.
  /// [containerName] The name of the storage container in which this blob should be created.
  /// [contentMd5] The MD5 sum of the blob contents, base64-encoded. Cannot be defined if blob type is Append.
  /// [contentType] The content type of the storage blob. Defaults to `application/octet-stream`.
  /// [metadata] A map of custom blob metadata.
  /// [resourceGroupName] The name of the resource group within the user's subscription.
  /// [source] An asset to copy to the blob contents. This field cannot be specified for Append blobs.
  /// [type] The type of the storage blob to be created. Defaults to 'Block'.
  new({
    this.accessTier,
    required this.accountName,
    this.blobName,
    required this.containerName,
    this.contentMd5,
    this.contentType,
    this.metadata,
    required this.resourceGroupName,
    this.source,
    pulumi.Input<BlobType?>? type,
  }) : type = type ?? pulumi.Input.fromValue(BlobType.fromValue('Block'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?pulumi.Input.mapOptionalInputValue<BlobAccessTier, String>(
        accessTier,
        (value) => value.wireValue,
      ),
      'accountName': accountName,
      'blobName': ?blobName,
      'containerName': containerName,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'source': ?source,
      'type': ?pulumi.Input.mapOptionalInputValue<BlobType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeEnumOptionalInput(
        map['accessTier'],
        BlobAccessTier.fromValue,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      blobName: pulumi.decodeOptionalInput(
        map['blobName'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      contentMd5: pulumi.decodeOptionalInput(
        map['contentMd5'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      type: pulumi.decodeEnumOptionalInput(map['type'], BlobType.fromValue),
    );
  }
}
