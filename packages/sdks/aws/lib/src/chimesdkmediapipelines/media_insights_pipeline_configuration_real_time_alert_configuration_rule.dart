// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'media_insights_pipeline_configuration_real_time_alert_configuration_rule_issue_detection_configuration.dart';
import 'media_insights_pipeline_configuration_real_time_alert_configuration_rule_keyword_match_configuration.dart';
import 'media_insights_pipeline_configuration_real_time_alert_configuration_rule_sentiment_configuration.dart';

class const MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRule({
  /// Configuration for an issue detection rule.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleIssueDetectionConfiguration?
  >?
  issueDetectionConfiguration,

  /// Configuration for a keyword match rule.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleKeywordMatchConfiguration?
  >?
  keywordMatchConfiguration,

  /// Configuration for a sentiment rule.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleSentimentConfiguration?
  >?
  sentimentConfiguration,

  /// Rule type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueDetectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleIssueDetectionConfiguration,
            Map<String, dynamic>
          >(issueDetectionConfiguration, (value) => value.toMap()),
      'keywordMatchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleKeywordMatchConfiguration,
            Map<String, dynamic>
          >(keywordMatchConfiguration, (value) => value.toMap()),
      'sentimentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleSentimentConfiguration,
            Map<String, dynamic>
          >(sentimentConfiguration, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueDetectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['issueDetectionConfiguration'],
        MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleIssueDetectionConfiguration
            .fromMap,
      ),
      keywordMatchConfiguration: pulumi.decodeOptionalObjectInput(
        map['keywordMatchConfiguration'],
        MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleKeywordMatchConfiguration
            .fromMap,
      ),
      sentimentConfiguration: pulumi.decodeOptionalObjectInput(
        map['sentimentConfiguration'],
        MediaInsightsPipelineConfigurationRealTimeAlertConfigurationRuleSentimentConfiguration
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
