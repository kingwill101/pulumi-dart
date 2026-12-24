// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_rule_filter_match_blob_index_tag.dart';

class const GetPolicyRuleFilter({
  /// An array of predefined values. Valid options are `blockBlob` and `appendBlob`.
  required final pulumi.Input<List<String>> blobTypes,

  /// A `matchBlobIndexTag` block as defined below. The block defines the blob index tag based filtering for blob objects.
  required final pulumi.Input<List<GetPolicyRuleFilterMatchBlobIndexTag>>
  matchBlobIndexTags,

  /// An array of strings for prefixes to be matched.
  required final pulumi.Input<List<String>> prefixMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobTypes': blobTypes,
      'matchBlobIndexTags':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleFilterMatchBlobIndexTag>,
            List<Map<String, dynamic>>
          >(
            matchBlobIndexTags,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleFilterMatchBlobIndexTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixMatches': prefixMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobTypes: pulumi.decodeInput(
        map['blobTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchBlobIndexTags: pulumi.decodeInput(
        map['matchBlobIndexTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyRuleFilterMatchBlobIndexTag.fromMap,
        ),
      ),
      prefixMatches: pulumi.decodeInput(
        map['prefixMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
