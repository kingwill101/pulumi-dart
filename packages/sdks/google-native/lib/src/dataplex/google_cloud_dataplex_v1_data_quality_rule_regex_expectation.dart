// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluates whether each column value matches a specified regex.
class const GoogleCloudDataplexV1DataQualityRuleRegexExpectation({
  /// Optional. A regular expression the column value is expected to match.
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regex': ?regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
