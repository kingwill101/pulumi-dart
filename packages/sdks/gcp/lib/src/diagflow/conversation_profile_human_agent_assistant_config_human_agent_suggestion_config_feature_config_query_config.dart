// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_query_config_context_filter_settings.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_query_config_dialogflow_query_source.dart';
import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config_query_config_sections.dart';

class const ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfig({
  /// Confidence threshold of query result.
  /// This feature is only supported for types: ARTICLE_SUGGESTION, FAQ, SMART_REPLY, SMART_COMPOSE, KNOWLEDGE_SEARCH, KNOWLEDGE_ASSIST, ENTITY_EXTRACTION.
  final pulumi.Input<double?>? confidenceThreshold,

  /// Determines how recent conversation context is filtered when generating suggestions. If unspecified, no messages will be dropped.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigContextFilterSettings?
  >?
  contextFilterSettings,

  /// Query from Dialogflow agent.
  /// This feature is supported for types: DIALOGFLOW_ASSIST.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource?
  >?
  dialogflowQuerySource,

  /// Maximum number of results to return.
  final pulumi.Input<int?>? maxResults,

  /// The customized sections chosen to return when requesting a summary of a conversation.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigSections?
  >?
  sections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceThreshold': ?confidenceThreshold,
      'contextFilterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigContextFilterSettings,
            Map<String, dynamic>
          >(contextFilterSettings, (value) => value.toMap()),
      'dialogflowQuerySource':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource,
            Map<String, dynamic>
          >(dialogflowQuerySource, (value) => value.toMap()),
      'maxResults': ?maxResults,
      'sections':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigSections,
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
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigContextFilterSettings
            .fromMap,
      ),
      dialogflowQuerySource: pulumi.decodeOptionalObjectInput(
        map['dialogflowQuerySource'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigDialogflowQuerySource
            .fromMap,
      ),
      maxResults: pulumi.decodeOptionalInput(
        map['maxResults'],
        pulumi.decodeInt,
      ),
      sections: pulumi.decodeOptionalObjectInput(
        map['sections'],
        ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigQueryConfigSections
            .fromMap,
      ),
    );
  }
}
