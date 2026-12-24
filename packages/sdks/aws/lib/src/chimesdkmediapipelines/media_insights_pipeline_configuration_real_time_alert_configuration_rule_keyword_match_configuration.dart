// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleKeywordMatchConfiguration({
  /// Collection of keywords to match.
  required final pulumi.Input<List<String>> keywords,

  /// Negate the rule.
  final pulumi.Input<bool?>? negate,

  /// Rule name.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keywords': keywords,
      'negate': ?negate,
      'ruleName': ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keywords: pulumi.decodeInput(
        map['keywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      negate: pulumi.decodeOptionalInput(map['negate'], pulumi.decodeBool),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
