// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_conversation_model_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_conversation_process_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_trigger_settings_response.dart';
import 'google_cloud_dialogflow_v2beta1_suggestion_feature_response.dart';

/// Config for suggestion features.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfigResponse({
  /// Configs of custom conversation model.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfigResponse
  >
  conversationModelConfig,

  /// Configs for processing conversation.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfigResponse
  >
  conversationProcessConfig,

  /// Optional. Disable the logging of search queries sent by human agents. It can prevent those queries from being stored at answer records. Supported features: KNOWLEDGE_SEARCH.
  required final pulumi.Input<bool> disableAgentQueryLogging,

  /// Automatically iterates all participants and tries to compile suggestions. Supported features: ARTICLE_SUGGESTION, FAQ, DIALOGFLOW_ASSIST, ENTITY_EXTRACTION, KNOWLEDGE_ASSIST.
  required final pulumi.Input<bool> enableEventBasedSuggestion,

  /// Configs of query.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigResponse
  >
  queryConfig,

  /// The suggestion feature.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1SuggestionFeatureResponse
  >
  suggestionFeature,

  /// Settings of suggestion trigger. Currently, only ARTICLE_SUGGESTION, FAQ, and DIALOGFLOW_ASSIST will use this field.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettingsResponse
  >
  suggestionTriggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationModelConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfigResponse,
            Map<String, dynamic>
          >(conversationModelConfig, (value) => value.toMap()),
      'conversationProcessConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfigResponse,
            Map<String, dynamic>
          >(conversationProcessConfig, (value) => value.toMap()),
      'disableAgentQueryLogging': disableAgentQueryLogging,
      'enableEventBasedSuggestion': enableEventBasedSuggestion,
      'queryConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigResponse,
            Map<String, dynamic>
          >(queryConfig, (value) => value.toMap()),
      'suggestionFeature':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1SuggestionFeatureResponse,
            Map<String, dynamic>
          >(suggestionFeature, (value) => value.toMap()),
      'suggestionTriggerSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettingsResponse,
            Map<String, dynamic>
          >(suggestionTriggerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationModelConfig: pulumi.decodeObjectInput(
        map['conversationModelConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfigResponse
            .fromMap,
      ),
      conversationProcessConfig: pulumi.decodeObjectInput(
        map['conversationProcessConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfigResponse
            .fromMap,
      ),
      disableAgentQueryLogging: pulumi.decodeInput(
        map['disableAgentQueryLogging'],
        pulumi.decodeBool,
      ),
      enableEventBasedSuggestion: pulumi.decodeInput(
        map['enableEventBasedSuggestion'],
        pulumi.decodeBool,
      ),
      queryConfig: pulumi.decodeObjectInput(
        map['queryConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigResponse
            .fromMap,
      ),
      suggestionFeature: pulumi.decodeObjectInput(
        map['suggestionFeature'],
        GoogleCloudDialogflowV2beta1SuggestionFeatureResponse.fromMap,
      ),
      suggestionTriggerSettings: pulumi.decodeObjectInput(
        map['suggestionTriggerSettings'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettingsResponse
            .fromMap,
      ),
    );
  }
}
