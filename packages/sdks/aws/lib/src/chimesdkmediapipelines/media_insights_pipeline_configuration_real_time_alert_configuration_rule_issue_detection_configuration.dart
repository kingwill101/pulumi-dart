// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleIssueDetectionConfiguration({
  /// Rule name.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleName': ruleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
