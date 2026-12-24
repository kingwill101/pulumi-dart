// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Prevents a term in the query from being used in search. Example: Don't search for "shoddy".
class const GoogleCloudRetailV2alphaRuleIgnoreActionResponse({
  /// Terms to ignore in the search query.
  required final pulumi.Input<List<String>> ignoreTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ignoreTerms': ignoreTerms};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreTerms: pulumi.decodeInput(
        map['ignoreTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
