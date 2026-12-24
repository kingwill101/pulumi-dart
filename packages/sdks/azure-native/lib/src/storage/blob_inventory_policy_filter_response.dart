// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_creation_time_response.dart';

/// An object that defines the blob inventory rule filter conditions. For 'Blob' definition.objectType all filter properties are applicable, 'blobTypes' is required and others are optional. For 'Container' definition.objectType only prefixMatch is applicable and is optional.
class const BlobInventoryPolicyFilterResponse({
  /// An array of predefined enum values. Valid values include blockBlob, appendBlob, pageBlob. Hns accounts does not support pageBlobs. This field is required when definition.objectType property is set to 'Blob'.
  final pulumi.Input<List<String>?>? blobTypes,

  /// This property is used to filter objects based on the object creation time
  final pulumi.Input<BlobInventoryCreationTimeResponse?>? creationTime,

  /// An array of strings with maximum 10 blob prefixes to be excluded from the inventory.
  final pulumi.Input<List<String>?>? excludePrefix,

  /// Includes blob versions in blob inventory when value is set to true. The definition.schemaFields values 'VersionId and IsCurrentVersion' are required if this property is set to true, else they must be excluded.
  final pulumi.Input<bool?>? includeBlobVersions,

  /// For 'Container' definition.objectType the definition.schemaFields must include 'Deleted, Version, DeletedTime and RemainingRetentionDays'. For 'Blob' definition.objectType and HNS enabled storage accounts the definition.schemaFields must include 'DeletionId, Deleted, DeletedTime and RemainingRetentionDays' and for Hns disabled accounts the definition.schemaFields must include 'Deleted and RemainingRetentionDays', else it must be excluded.
  final pulumi.Input<bool?>? includeDeleted,

  /// Includes blob snapshots in blob inventory when value is set to true. The definition.schemaFields value 'Snapshot' is required if this property is set to true, else it must be excluded.
  final pulumi.Input<bool?>? includeSnapshots,

  /// An array of strings with maximum 10 blob prefixes to be included in the inventory.
  final pulumi.Input<List<String>?>? prefixMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobTypes': ?blobTypes,
      'creationTime':
          ?pulumi.Input.mapOptionalInputValue<
            BlobInventoryCreationTimeResponse,
            Map<String, dynamic>
          >(creationTime, (value) => value.toMap()),
      'excludePrefix': ?excludePrefix,
      'includeBlobVersions': ?includeBlobVersions,
      'includeDeleted': ?includeDeleted,
      'includeSnapshots': ?includeSnapshots,
      'prefixMatch': ?prefixMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobTypes: pulumi.decodeOptionalInput(
        map['blobTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creationTime: pulumi.decodeOptionalObjectInput(
        map['creationTime'],
        BlobInventoryCreationTimeResponse.fromMap,
      ),
      excludePrefix: pulumi.decodeOptionalInput(
        map['excludePrefix'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeBlobVersions: pulumi.decodeOptionalInput(
        map['includeBlobVersions'],
        pulumi.decodeBool,
      ),
      includeDeleted: pulumi.decodeOptionalInput(
        map['includeDeleted'],
        pulumi.decodeBool,
      ),
      includeSnapshots: pulumi.decodeOptionalInput(
        map['includeSnapshots'],
        pulumi.decodeBool,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
