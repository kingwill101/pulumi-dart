// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config_context_filter_settings_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config_dialogflow_query_source_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config_document_query_source_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_query_config_knowledge_base_query_source_response.dart';

/// Config for suggestion query.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigResponse({
  /// Confidence threshold of query result. Agent Assist gives each suggestion a score in the range [0.0, 1.0], based on the relevance between the suggestion and the current conversation context. A score of 0.0 has no relevance, while a score of 1.0 has high relevance. Only suggestions with a score greater than or equal to the value of this field are included in the results. For a baseline model (the default), the recommended value is in the range [0.05, 0.1]. For a custom model, there is no recommended value. Tune this value by starting from a very low value and slowly increasing until you have desired results. If this field is not set, it is default to 0.0, which means that all suggestions are returned. Supported features: ARTICLE_SUGGESTION, FAQ, SMART_REPLY, SMART_COMPOSE, KNOWLEDGE_SEARCH, KNOWLEDGE_ASSIST, ENTITY_EXTRACTION.
  required final pulumi.Input<double> confidenceThreshold,

  /// Determines how recent conversation context is filtered when generating suggestions. If unspecified, no messages will be dropped.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigContextFilterSettingsResponse
  >
  contextFilterSettings,

  /// Query from Dialogflow agent. It is used by DIALOGFLOW_ASSIST, ENTITY_EXTRACTION.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDialogflowQuerySourceResponse
  >
  dialogflowQuerySource,

  /// Query from knowledge base document. It is used by: SMART_REPLY, SMART_COMPOSE.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDocumentQuerySourceResponse
  >
  documentQuerySource,

  /// Query from knowledgebase. It is used by: ARTICLE_SUGGESTION, FAQ.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigKnowledgeBaseQuerySourceResponse
  >
  knowledgeBaseQuerySource,

  /// Maximum number of results to return. Currently, if unset, defaults to 10. And the max number is 20.
  required final pulumi.Input<int> maxResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceThreshold': confidenceThreshold,
      'contextFilterSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigContextFilterSettingsResponse,
            Map<String, dynamic>
          >(contextFilterSettings, (value) => value.toMap()),
      'dialogflowQuerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDialogflowQuerySourceResponse,
            Map<String, dynamic>
          >(dialogflowQuerySource, (value) => value.toMap()),
      'documentQuerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDocumentQuerySourceResponse,
            Map<String, dynamic>
          >(documentQuerySource, (value) => value.toMap()),
      'knowledgeBaseQuerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigKnowledgeBaseQuerySourceResponse,
            Map<String, dynamic>
          >(knowledgeBaseQuerySource, (value) => value.toMap()),
      'maxResults': maxResults,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceThreshold: pulumi.decodeInput(
        map['confidenceThreshold'],
        pulumi.decodeNumber,
      ),
      contextFilterSettings: pulumi.decodeObjectInput(
        map['contextFilterSettings'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigContextFilterSettingsResponse
            .fromMap,
      ),
      dialogflowQuerySource: pulumi.decodeObjectInput(
        map['dialogflowQuerySource'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDialogflowQuerySourceResponse
            .fromMap,
      ),
      documentQuerySource: pulumi.decodeObjectInput(
        map['documentQuerySource'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDocumentQuerySourceResponse
            .fromMap,
      ),
      knowledgeBaseQuerySource: pulumi.decodeObjectInput(
        map['knowledgeBaseQuerySource'],
        GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigKnowledgeBaseQuerySourceResponse
            .fromMap,
      ),
      maxResults: pulumi.decodeInput(map['maxResults'], pulumi.decodeInt),
    );
  }
}
