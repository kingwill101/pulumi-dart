// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Summary statistics of a custom dictionary.
class const GooglePrivacyDlpV2LargeCustomDictionaryStatsResponse({
  /// Approximate number of distinct phrases in the dictionary.
  required final pulumi.Input<String> approxNumPhrases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'approxNumPhrases': approxNumPhrases};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approxNumPhrases: pulumi.decodeInput(
        map['approxNumPhrases'],
        pulumi.decodeString,
      ),
    );
  }
}
