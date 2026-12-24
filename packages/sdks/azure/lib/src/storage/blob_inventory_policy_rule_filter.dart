// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlobInventoryPolicyRuleFilter({
  /// A set of blob types. Possible values are `blockBlob`, `appendBlob`, and `pageBlob`. The storage account with `isHnsEnabled` is `true` doesn't support `pageBlob`.
  ///
  /// &gt; **Note:** The `rules.*.schema_fields` for this rule has to include `BlobType` so that you can specify the `blobTypes`.
  required final pulumi.Input<List<String>> blobTypes,

  /// A set of strings for blob prefixes to be excluded. Maximum of 10 blob prefixes.
  final pulumi.Input<List<String>?>? excludePrefixes,

  /// Includes blob versions in blob inventory or not? Defaults to `false`.
  ///
  /// &gt; **Note:** The `rules.*.schema_fields` for this rule has to include `IsCurrentVersion` and `VersionId` so that you can specify the `includeBlobVersions`.
  final pulumi.Input<bool?>? includeBlobVersions,

  /// Includes deleted blobs in blob inventory or not? Defaults to `false`.
  ///
  /// &gt; **Note:** If `rules.*.scope` is `Container`, the `rules.*.schema_fields` for this rule must include `Deleted`, `Version`, `DeletedTime`, and `RemainingRetentionDays` so that you can specify the `includeDeleted`. If `rules.*.scope` is `Blob`, the `rules.*.schema_fields` must include `Deleted` and `RemainingRetentionDays` so that you can specify the `includeDeleted`. If `rules.*.scope` is `Blob` and the storage account specified by `storageAccountId` has hierarchical namespaces enabled (`isHnsEnabled` is `true` on the storage account), the `rules.*.schema_fields` for this rule must include `Deleted`, `Version`, `DeletedTime`, and `RemainingRetentionDays` so that you can specify the `includeDeleted`.
  final pulumi.Input<bool?>? includeDeleted,

  /// Includes blob snapshots in blob inventory or not? Defaults to `false`.
  ///
  /// &gt; **Note:** The `rules.*.schema_fields` for this rule has to include `Snapshot` so that you can specify the `includeSnapshots`.
  final pulumi.Input<bool?>? includeSnapshots,

  /// A set of strings for blob prefixes to be matched. Maximum of 10 blob prefixes.
  final pulumi.Input<List<String>?>? prefixMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobTypes': blobTypes,
      'excludePrefixes': ?excludePrefixes,
      'includeBlobVersions': ?includeBlobVersions,
      'includeDeleted': ?includeDeleted,
      'includeSnapshots': ?includeSnapshots,
      'prefixMatches': ?prefixMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobTypes: pulumi.decodeInput(
        map['blobTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludePrefixes: pulumi.decodeOptionalInput(
        map['excludePrefixes'],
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
      prefixMatches: pulumi.decodeOptionalInput(
        map['prefixMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
