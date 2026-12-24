// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_human_agent_assistant_config_conversation_model_config.dart';
import 'google_cloud_dialogflow_v2_human_agent_assistant_config_conversation_process_config.dart';
import 'google_cloud_dialogflow_v2_human_agent_assistant_config_suggestion_query_config.dart';
import 'google_cloud_dialogflow_v2_human_agent_assistant_config_suggestion_trigger_settings.dart';
import 'google_cloud_dialogflow_v2_suggestion_feature.dart';

/// Config for suggestion features.
class const GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionFeatureConfig({
  /// Configs of custom conversation model.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationModelConfig?
  >?
  conversationModelConfig,

  /// Configs for processing conversation.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationProcessConfig?
  >?
  conversationProcessConfig,

  /// Optional. Disable the logging of search queries sent by human agents. It can prevent those queries from being stored at answer records. Supported features: KNOWLEDGE_SEARCH.
  final pulumi.Input<bool?>? disableAgentQueryLogging,

  /// Automatically iterates all participants and tries to compile suggestions. Supported features: ARTICLE_SUGGESTION, FAQ, DIALOGFLOW_ASSIST, KNOWLEDGE_ASSIST.
  final pulumi.Input<bool?>? enableEventBasedSuggestion,

  /// Configs of query.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionQueryConfig?
  >?
  queryConfig,

  /// The suggestion feature.
  final pulumi.Input<GoogleCloudDialogflowV2SuggestionFeature?>?
  suggestionFeature,

  /// Settings of suggestion trigger. Currently, only ARTICLE_SUGGESTION and FAQ will use this field.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionTriggerSettings?
  >?
  suggestionTriggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationModelConfig,
            Map<String, dynamic>
          >(conversationModelConfig, (value) => value.toMap()),
      'conversationProcessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationProcessConfig,
            Map<String, dynamic>
          >(conversationProcessConfig, (value) => value.toMap()),
      'disableAgentQueryLogging': ?disableAgentQueryLogging,
      'enableEventBasedSuggestion': ?enableEventBasedSuggestion,
      'queryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionQueryConfig,
            Map<String, dynamic>
          >(queryConfig, (value) => value.toMap()),
      'suggestionFeature':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2SuggestionFeature,
            Map<String, dynamic>
          >(suggestionFeature, (value) => value.toMap()),
      'suggestionTriggerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionTriggerSettings,
            Map<String, dynamic>
          >(suggestionTriggerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationModelConfig: pulumi.decodeOptionalObjectInput(
        map['conversationModelConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationModelConfig
            .fromMap,
      ),
      conversationProcessConfig: pulumi.decodeOptionalObjectInput(
        map['conversationProcessConfig'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigConversationProcessConfig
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
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionQueryConfig
            .fromMap,
      ),
      suggestionFeature: pulumi.decodeOptionalObjectInput(
        map['suggestionFeature'],
        GoogleCloudDialogflowV2SuggestionFeature.fromMap,
      ),
      suggestionTriggerSettings: pulumi.decodeOptionalObjectInput(
        map['suggestionTriggerSettings'],
        GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionTriggerSettings
            .fromMap,
      ),
    );
  }
}
