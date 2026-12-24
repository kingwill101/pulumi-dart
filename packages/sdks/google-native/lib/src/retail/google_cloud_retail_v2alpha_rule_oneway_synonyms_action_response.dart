// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maps a set of terms to a set of synonyms. Set of synonyms will be treated as synonyms of each query term only. `query_terms` will not be treated as synonyms of each other. Example: "sneakers" will use a synonym of "shoes". "shoes" will not use a synonym of "sneakers".
class const GoogleCloudRetailV2alphaRuleOnewaySynonymsActionResponse({
  /// Will be [deprecated = true] post migration;
  required final pulumi.Input<List<String>> onewayTerms,

  /// Terms from the search query. Will treat synonyms as their synonyms. Not themselves synonyms of the synonyms. Can specify up to 100 terms.
  required final pulumi.Input<List<String>> queryTerms,

  /// Defines a set of synonyms. Cannot contain duplicates. Can specify up to 100 synonyms.
  required final pulumi.Input<List<String>> synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onewayTerms': onewayTerms,
      'queryTerms': queryTerms,
      'synonyms': synonyms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onewayTerms: pulumi.decodeInput(
        map['onewayTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTerms: pulumi.decodeInput(
        map['queryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      synonyms: pulumi.decodeInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
