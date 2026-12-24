// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_human_agent_assistant_config_end_user_suggestion_config_feature_config_query_config_context_filter_settings.dart';
import 'conversation_profile_human_agent_assistant_config_end_user_suggestion_config_feature_config_query_config_dialogflow_query_source.dart';
import 'conversation_profile_human_agent_assistant_config_end_user_suggestion_config_feature_config_query_config_document_query_source.dart';
import 'conversation_profile_human_agent_assistant_config_end_user_suggestion_config_feature_config_query_config_knowledge_base_query_source.dart';
import 'conversation_profile_human_agent_assistant_config_end_user_suggestion_config_feature_config_query_config_sections.dart';

class const ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfig({
  /// Confidence threshold of query result.
  /// This feature is only supported for types: ARTICLE_SUGGESTION, FAQ, SMART_REPLY, SMART_COMPOSE, KNOWLEDGE_SEARCH, KNOWLEDGE_ASSIST, ENTITY_EXTRACTION.
  final pulumi.Input<double?>? confidenceThreshold,

  /// Determines how recent conversation context is filtered when generating suggestions. If unspecified, no messages will be dropped.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigContextFilterSettings?
  >?
  contextFilterSettings,

  /// Query from Dialogflow agent.
  /// This feature is supported for types: DIALOGFLOW_ASSIST.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource?
  >?
  dialogflowQuerySource,

  /// Query from knowledge base document.
  /// This feature is supported for types: SMART_REPLY, SMART_COMPOSE.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDocumentQuerySource?
  >?
  documentQuerySource,

  /// Query from knowledgebase.
  /// This feature is only supported for types: ARTICLE_SUGGESTION, FAQ.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigKnowledgeBaseQuerySource?
  >?
  knowledgeBaseQuerySource,

  /// Maximum number of results to return.
  final pulumi.Input<int?>? maxResults,

  /// The customized sections chosen to return when requesting a summary of a conversation.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigSections?
  >?
  sections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceThreshold': ?confidenceThreshold,
      'contextFilterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigContextFilterSettings,
            Map<String, dynamic>
          >(contextFilterSettings, (value) => value.toMap()),
      'dialogflowQuerySource':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource,
            Map<String, dynamic>
          >(dialogflowQuerySource, (value) => value.toMap()),
      'documentQuerySource':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDocumentQuerySource,
            Map<String, dynamic>
          >(documentQuerySource, (value) => value.toMap()),
      'knowledgeBaseQuerySource':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigKnowledgeBaseQuerySource,
            Map<String, dynamic>
          >(knowledgeBaseQuerySource, (value) => value.toMap()),
      'maxResults': ?maxResults,
      'sections':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigSections,
            Map<String, dynamic>
          >(sections, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceThreshold: pulumi.decodeOptionalInput(
        map['confidenceThreshold'],
        pulumi.decodeNumber,
      ),
      contextFilterSettings: pulumi.decodeOptionalObjectInput(
        map['contextFilterSettings'],
        ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigContextFilterSettings
            .fromMap,
      ),
      dialogflowQuerySource: pulumi.decodeOptionalObjectInput(
        map['dialogflowQuerySource'],
        ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource
            .fromMap,
      ),
      documentQuerySource: pulumi.decodeOptionalObjectInput(
        map['documentQuerySource'],
        ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDocumentQuerySource
            .fromMap,
      ),
      knowledgeBaseQuerySource: pulumi.decodeOptionalObjectInput(
        map['knowledgeBaseQuerySource'],
        ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigKnowledgeBaseQuerySource
            .fromMap,
      ),
      maxResults: pulumi.decodeOptionalInput(
        map['maxResults'],
        pulumi.decodeInt,
      ),
      sections: pulumi.decodeOptionalObjectInput(
        map['sections'],
        ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigSections
            .fromMap,
      ),
    );
  }
}
