// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecRuleRegexExpectation({
  /// A regular expression the column value is expected to match.
  required final pulumi.Input<String> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regex': regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(regex: pulumi.decodeInput(map['regex'], pulumi.decodeString));
  }
}
