// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_conversation_model_config.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_conversation_process_config.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_query_config.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_suggestion_feature.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_suggestion_trigger_settings.dart';

class const ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfig({
  /// Configs of custom conversation model.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationModelConfig?
  >?
  conversationModelConfig,

  /// Config to process conversation.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationProcessConfig?
  >?
  conversationProcessConfig,

  /// Disable the logging of search queries sent by human agents. It can prevent those queries from being stored at answer records.
  /// This feature is only supported for types: KNOWLEDGE_SEARCH.
  final pulumi.Input<bool?>? disableAgentQueryLogging,

  /// Enable including conversation context during query answer generation.
  /// This feature is only supported for types: KNOWLEDGE_SEARCH.
  final pulumi.Input<bool?>? enableConversationAugmentedQuery,

  /// Automatically iterates all participants and tries to compile suggestions.
  /// This feature is only supported for types: ARTICLE_SUGGESTION, FAQ, DIALOGFLOW_ASSIST, KNOWLEDGE_ASSIST.
  final pulumi.Input<bool?>? enableEventBasedSuggestion,

  /// Enable query suggestion only.
  /// This feature is only supported for types: KNOWLEDGE_ASSIST
  final pulumi.Input<bool?>? enableQuerySuggestionOnly,

  /// Enable query suggestion even if we can't find its answer. By default, queries are suggested only if we find its answer.
  /// This feature is only supported for types: KNOWLEDGE_ASSIST.
  final pulumi.Input<bool?>? enableQuerySuggestionWhenNoAnswer,

  /// Configs of query.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfig?
  >?
  queryConfig,

  /// The suggestion feature.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionFeature?
  >?
  suggestionFeature,

  /// Settings of suggestion trigger.
  /// This feature is only supported for types: ARTICLE_SUGGESTION, FAQ.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionTriggerSettings?
  >?
  suggestionTriggerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationModelConfig,
            Map<String, dynamic>
          >(conversationModelConfig, (value) => value.toMap()),
      'conversationProcessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationProcessConfig,
            Map<String, dynamic>
          >(conversationProcessConfig, (value) => value.toMap()),
      'disableAgentQueryLogging': ?disableAgentQueryLogging,
      'enableConversationAugmentedQuery': ?enableConversationAugmentedQuery,
      'enableEventBasedSuggestion': ?enableEventBasedSuggestion,
      'enableQuerySuggestionOnly': ?enableQuerySuggestionOnly,
      'enableQuerySuggestionWhenNoAnswer': ?enableQuerySuggestionWhenNoAnswer,
      'queryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfig,
            Map<String, dynamic>
          >(queryConfig, (value) => value.toMap()),
      'suggestionFeature':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionFeature,
            Map<String, dynamic>
          >(suggestionFeature, (value) => value.toMap()),
      'suggestionTriggerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionTriggerSettings,
            Map<String, dynamic>
          >(suggestionTriggerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationModelConfig: pulumi.decodeOptionalObjectInput(
        map['conversationModelConfig'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationModelConfig
            .fromMap,
      ),
      conversationProcessConfig: pulumi.decodeOptionalObjectInput(
        map['conversationProcessConfig'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationProcessConfig
            .fromMap,
      ),
      disableAgentQueryLogging: pulumi.decodeOptionalInput(
        map['disableAgentQueryLogging'],
        pulumi.decodeBool,
      ),
      enableConversationAugmentedQuery: pulumi.decodeOptionalInput(
        map['enableConversationAugmentedQuery'],
        pulumi.decodeBool,
      ),
      enableEventBasedSuggestion: pulumi.decodeOptionalInput(
        map['enableEventBasedSuggestion'],
        pulumi.decodeBool,
      ),
      enableQuerySuggestionOnly: pulumi.decodeOptionalInput(
        map['enableQuerySuggestionOnly'],
        pulumi.decodeBool,
      ),
      enableQuerySuggestionWhenNoAnswer: pulumi.decodeOptionalInput(
        map['enableQuerySuggestionWhenNoAnswer'],
        pulumi.decodeBool,
      ),
      queryConfig: pulumi.decodeOptionalObjectInput(
        map['queryConfig'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfig
            .fromMap,
      ),
      suggestionFeature: pulumi.decodeOptionalObjectInput(
        map['suggestionFeature'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionFeature
            .fromMap,
      ),
      suggestionTriggerSettings: pulumi.decodeOptionalObjectInput(
        map['suggestionTriggerSettings'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigSuggestionTriggerSettings
            .fromMap,
      ),
    );
  }
}
