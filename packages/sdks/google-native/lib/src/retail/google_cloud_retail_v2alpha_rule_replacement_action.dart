// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replaces a term in the query. Multiple replacement candidates can be specified. All `query_terms` will be replaced with the replacement term. Example: Replace "gShoe" with "google shoe".
class const GoogleCloudRetailV2alphaRuleReplacementAction({
  /// Terms from the search query. Will be replaced by replacement term. Can specify up to 100 terms.
  final pulumi.Input<List<String>?>? queryTerms,

  /// Term that will be used for replacement.
  final pulumi.Input<String?>? replacementTerm,

  /// Will be [deprecated = true] post migration;
  final pulumi.Input<String?>? term,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryTerms': ?queryTerms,
      'replacementTerm': ?replacementTerm,
      'term': ?term,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryTerms: pulumi.decodeOptionalInput(
        map['queryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replacementTerm: pulumi.decodeOptionalInput(
        map['replacementTerm'],
        pulumi.decodeString,
      ),
      term: pulumi.decodeOptionalInput(map['term'], pulumi.decodeString),
    );
  }
}
