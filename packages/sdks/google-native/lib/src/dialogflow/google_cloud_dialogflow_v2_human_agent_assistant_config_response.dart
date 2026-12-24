// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_human_agent_assistant_config_message_analysis_config_response.dart';
import 'google_cloud_dialogflow_v2_human_agent_assistant_config_suggestion_config_response.dart';
import 'google_cloud_dialogflow_v2_notification_config_response.dart';

/// Defines the Human Agent Assist to connect to a conversation.
class const GoogleCloudDialogflowV2HumanAgentAssistantConfigResponse({
  /// Configuration for agent assistance of end user participant. Currently, this feature is not general available, please contact Google to get access.
  required final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse
  >
  endUserSuggestionConfig,

  /// Configuration for agent assistance of human agent participant.
  required final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse
  >
  humanAgentSuggestionConfig,

  /// Configuration for message analysis.
  required final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfigResponse
  >
  messageAnalysisConfig,

  /// Pub/Sub topic on which to publish new agent assistant events.
  required final pulumi.Input<GoogleCloudDialogflowV2NotificationConfigResponse>
  notificationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endUserSuggestionConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse,
            Map<String, dynamic>
          >(endUserSuggestionConfig, (value) => value.toMap()),
      'humanAgentSuggestionConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse,
            Map<String, dynamic>
          >(humanAgentSuggestionConfig, (value) => value.toMap()),
      'messageAnalysisConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfigResponse,
            Map<String, dynamic>
          >(messageAnalysisConfig, (value) => value.toMap()),
      'notificationConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2NotificationConfigResponse,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endUserSuggestionConfig: pulumi.decodeObjectInput(
        map['endUserSuggestionConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse
            .fromMap,
      ),
      humanAgentSuggestionConfig: pulumi.decodeObjectInput(
        map['humanAgentSuggestionConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse
            .fromMap,
      ),
      messageAnalysisConfig: pulumi.decodeObjectInput(
        map['messageAnalysisConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigMessageAnalysisConfigResponse
            .fromMap,
      ),
      notificationConfig: pulumi.decodeObjectInput(
        map['notificationConfig'],
        GoogleCloudDialogflowV2NotificationConfigResponse.fromMap,
      ),
    );
  }
}
