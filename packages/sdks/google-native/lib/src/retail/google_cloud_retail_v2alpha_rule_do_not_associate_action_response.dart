// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Prevents `query_term` from being associated with specified terms during search. Example: Don't associate "gShoe" and "cheap".
class const GoogleCloudRetailV2alphaRuleDoNotAssociateActionResponse({
  /// Cannot contain duplicates or the query term. Can specify up to 100 terms.
  required final pulumi.Input<List<String>> doNotAssociateTerms,

  /// Terms from the search query. Will not consider do_not_associate_terms for search if in search query. Can specify up to 100 terms.
  required final pulumi.Input<List<String>> queryTerms,

  /// Will be [deprecated = true] post migration;
  required final pulumi.Input<List<String>> terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doNotAssociateTerms': doNotAssociateTerms,
      'queryTerms': queryTerms,
      'terms': terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doNotAssociateTerms: pulumi.decodeInput(
        map['doNotAssociateTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTerms: pulumi.decodeInput(
        map['queryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terms: pulumi.decodeInput(
        map['terms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
