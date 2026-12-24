// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_human_agent_assistant_config_message_analysis_config.dart';
import 'google_cloud_dialogflow_v2_human_agent_assistant_config_suggestion_config.dart';
import 'google_cloud_dialogflow_v2_notification_config.dart';

/// Defines the Human Agent Assist to connect to a conversation.
class const GoogleCloudDialogflowV2HumanAgentAssistantConfig({
  /// Configuration for agent assistance of end user participant. Currently, this feature is not general available, please contact Google to get access.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig?
  >?
  endUserSuggestionConfig,

  /// Configuration for agent assistance of human agent participant.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig?
  >?
  humanAgentSuggestionConfig,

  /// Configuration for message analysis.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfig?
  >?
  messageAnalysisConfig,

  /// Pub/Sub topic on which to publish new agent assistant events.
  final pulumi.Input<GoogleCloudDialogflowV2NotificationConfig?>?
  notificationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endUserSuggestionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig,
            Map<String, dynamic>
          >(endUserSuggestionConfig, (value) => value.toMap()),
      'humanAgentSuggestionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig,
            Map<String, dynamic>
          >(humanAgentSuggestionConfig, (value) => value.toMap()),
      'messageAnalysisConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfig,
            Map<String, dynamic>
          >(messageAnalysisConfig, (value) => value.toMap()),
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2NotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endUserSuggestionConfig: pulumi.decodeOptionalObjectInput(
        map['endUserSuggestionConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig
            .fromMap,
      ),
      humanAgentSuggestionConfig: pulumi.decodeOptionalObjectInput(
        map['humanAgentSuggestionConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfig
            .fromMap,
      ),
      messageAnalysisConfig: pulumi.decodeOptionalObjectInput(
        map['messageAnalysisConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfig
            .fromMap,
      ),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        GoogleCloudDialogflowV2NotificationConfig.fromMap,
      ),
    );
  }
}
