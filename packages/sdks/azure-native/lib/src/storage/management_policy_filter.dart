// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_filter.dart';

/// Filters limit rule actions to a subset of blobs within the storage account. If multiple filters are defined, a logical AND is performed on all filters.
class const ManagementPolicyFilter({
  /// An array of blob index tag based filters, there can be at most 10 tag filters
  final pulumi.Input<List<TagFilter>?>? blobIndexMatch,

  /// An array of predefined enum values. Currently blockBlob supports all tiering and delete actions. Only delete actions are supported for appendBlob.
  required final pulumi.Input<List<String>> blobTypes,

  /// An array of strings for prefixes to be match.
  final pulumi.Input<List<String>?>? prefixMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobIndexMatch':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagFilter>,
            List<Map<String, dynamic>>
          >(
            blobIndexMatch,
            (value) => pulumi.Input.encodeList<TagFilter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'blobTypes': blobTypes,
      'prefixMatch': ?prefixMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobIndexMatch: pulumi.decodeOptionalInput(
        map['blobIndexMatch'],
        (value) => pulumi.decodeObjectList(value, TagFilter.fromMap),
      ),
      blobTypes: pulumi.decodeInput(
        map['blobTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
