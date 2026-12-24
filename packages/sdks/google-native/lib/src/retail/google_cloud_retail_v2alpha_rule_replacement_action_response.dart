// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replaces a term in the query. Multiple replacement candidates can be specified. All `query_terms` will be replaced with the replacement term. Example: Replace "gShoe" with "google shoe".
class const GoogleCloudRetailV2alphaRuleReplacementActionResponse({
  /// Terms from the search query. Will be replaced by replacement term. Can specify up to 100 terms.
  required final pulumi.Input<List<String>> queryTerms,

  /// Term that will be used for replacement.
  required final pulumi.Input<String> replacementTerm,

  /// Will be [deprecated = true] post migration;
  required final pulumi.Input<String> term,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryTerms': queryTerms,
      'replacementTerm': replacementTerm,
      'term': term,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryTerms: pulumi.decodeInput(
        map['queryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replacementTerm: pulumi.decodeInput(
        map['replacementTerm'],
        pulumi.decodeString,
      ),
      term: pulumi.decodeInput(map['term'], pulumi.decodeString),
    );
  }
}
