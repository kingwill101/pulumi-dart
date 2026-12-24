// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maps a set of terms to a set of synonyms. Set of synonyms will be treated as synonyms of each query term only. `query_terms` will not be treated as synonyms of each other. Example: "sneakers" will use a synonym of "shoes". "shoes" will not use a synonym of "sneakers".
class const GoogleCloudRetailV2alphaRuleOnewaySynonymsAction({
  /// Will be [deprecated = true] post migration;
  final pulumi.Input<List<String>?>? onewayTerms,

  /// Terms from the search query. Will treat synonyms as their synonyms. Not themselves synonyms of the synonyms. Can specify up to 100 terms.
  final pulumi.Input<List<String>?>? queryTerms,

  /// Defines a set of synonyms. Cannot contain duplicates. Can specify up to 100 synonyms.
  final pulumi.Input<List<String>?>? synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onewayTerms': ?onewayTerms,
      'queryTerms': ?queryTerms,
      'synonyms': ?synonyms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onewayTerms: pulumi.decodeOptionalInput(
        map['onewayTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTerms: pulumi.decodeOptionalInput(
        map['queryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
