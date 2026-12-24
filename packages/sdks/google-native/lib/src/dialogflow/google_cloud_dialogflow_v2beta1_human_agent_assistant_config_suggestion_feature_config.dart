// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_conversation_model_config.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_conversation_process_config.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_trigger_settings.dart';
import 'google_cloud_dialogflow_v2beta1_suggestion_feature.dart';

/// Config for suggestion features.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfig({
  /// Configs of custom conversation model.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfig?
  >?
  conversationModelConfig,

  /// Configs for processing conversation.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfig?
  >?
  conversationProcessConfig,

  /// Optional. Disable the logging of search queries sent by human agents. It can prevent those queries from being stored at answer records. Supported features: KNOWLEDGE_SEARCH.
  final pulumi.Input<bool?>? disableAgentQueryLogging,

  /// Automatically iterates all participants and tries to compile suggestions. Supported features: ARTICLE_SUGGESTION, FAQ, DIALOGFLOW_ASSIST, ENTITY_EXTRACTION, KNOWLEDGE_ASSIST.
  final pulumi.Input<bool?>? enableEventBasedSuggestion,

  /// Configs of query.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfig?
  >?
  queryConfig,

  /// The suggestion feature.
  final pulumi.Input<GoogleCloudDialogflowV2beta1SuggestionFeature?>?
  suggestionFeature,

  /// Settings of suggestion trigger. Currently, only ARTICLE_SUGGESTION, FAQ, and DIALOGFLOW_ASSIST will use this field.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettings?
  >?
  suggestionTriggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfig,
            Map<String, dynamic>
          >(conversationModelConfig, (value) => value.toMap()),
      'conversationProcessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfig,
            Map<String, dynamic>
          >(conversationProcessConfig, (value) => value.toMap()),
      'disableAgentQueryLogging': ?disableAgentQueryLogging,
      'enableEventBasedSuggestion': ?enableEventBasedSuggestion,
      'queryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfig,
            Map<String, dynamic>
          >(queryConfig, (value) => value.toMap()),
      'suggestionFeature':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1SuggestionFeature,
            Map<String, dynamic>
          >(suggestionFeature, (value) => value.toMap()),
      'suggestionTriggerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettings,
            Map<String, dynamic>
          >(suggestionTriggerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationModelConfig: pulumi.decodeOptionalObjectInput(
        map['conversationModelConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationModelConfig
            .fromMap,
      ),
      conversationProcessConfig: pulumi.decodeOptionalObjectInput(
        map['conversationProcessConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfig
            .fromMap,
      ),
      disableAgentQueryLogging: pulumi.decodeOptionalInput(
        map['disableAgentQueryLogging'],
        pulumi.decodeBool,
      ),
      enableEventBasedSuggestion: pulumi.decodeOptionalInput(
        map['enableEventBasedSuggestion'],
        pulumi.decodeBool,
      ),
      queryConfig: pulumi.decodeOptionalObjectInput(
        map['queryConfig'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfig
            .fromMap,
      ),
      suggestionFeature: pulumi.decodeOptionalObjectInput(
        map['suggestionFeature'],
        GoogleCloudDialogflowV2beta1SuggestionFeature.fromMap,
      ),
      suggestionTriggerSettings: pulumi.decodeOptionalObjectInput(
        map['suggestionTriggerSettings'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionTriggerSettings
            .fromMap,
      ),
    );
  }
}
