// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleSentimentConfiguration({
  /// Rule name.
  required final pulumi.Input<String> ruleName,

  /// Sentiment type to match.
  required final pulumi.Input<String> sentimentType,

  /// Analysis interval.
  required final pulumi.Input<int> timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleName': ruleName,
      'sentimentType': sentimentType,
      'timePeriod': timePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      sentimentType: pulumi.decodeInput(
        map['sentimentType'],
        pulumi.decodeString,
      ),
      timePeriod: pulumi.decodeInput(map['timePeriod'], pulumi.decodeInt),
    );
  }
}
