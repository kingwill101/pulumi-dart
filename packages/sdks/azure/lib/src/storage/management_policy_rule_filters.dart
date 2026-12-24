// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_rule_filters_match_blob_index_tag.dart';

class const ManagementPolicyRuleFilters({
  /// An array of predefined values. Valid options are `blockBlob` and `appendBlob`.
  required final pulumi.Input<List<String>> blobTypes,

  /// A `matchBlobIndexTag` block as defined below. The block defines the blob index tag based filtering for blob objects.
  ///
  /// &gt; **Note:** The `matchBlobIndexTag` property requires enabling the `blobIndex` feature with [PSH or CLI commands](https://azure.microsoft.com/en-us/blog/manage-and-find-data-with-blob-index-for-azure-storage-now-in-preview/).
  final pulumi.Input<List<ManagementPolicyRuleFiltersMatchBlobIndexTag>?>?
  matchBlobIndexTags,

  /// An array of strings for prefixes to be matched.
  final pulumi.Input<List<String>?>? prefixMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobTypes': blobTypes,
      'matchBlobIndexTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementPolicyRuleFiltersMatchBlobIndexTag>,
            List<Map<String, dynamic>>
          >(
            matchBlobIndexTags,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementPolicyRuleFiltersMatchBlobIndexTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixMatches': ?prefixMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobTypes: pulumi.decodeInput(
        map['blobTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchBlobIndexTags: pulumi.decodeOptionalInput(
        map['matchBlobIndexTags'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementPolicyRuleFiltersMatchBlobIndexTag.fromMap,
        ),
      ),
      prefixMatches: pulumi.decodeOptionalInput(
        map['prefixMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
