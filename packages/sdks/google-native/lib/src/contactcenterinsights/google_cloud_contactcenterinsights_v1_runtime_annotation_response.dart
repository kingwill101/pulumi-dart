// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_annotation_boundary_response.dart';
import 'google_cloud_contactcenterinsights_v1_answer_feedback_response.dart';
import 'google_cloud_contactcenterinsights_v1_article_suggestion_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_summarization_suggestion_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_dialogflow_interaction_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_faq_answer_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_smart_compose_suggestion_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_smart_reply_data_response.dart';

/// An annotation that was generated during the customer and agent interaction.
class const GoogleCloudContactcenterinsightsV1RuntimeAnnotationResponse({
  /// The unique identifier of the annotation. Format: projects/{project}/locations/{location}/conversationDatasets/{dataset}/conversationDataItems/{data_item}/conversationAnnotations/{annotation}
  required final pulumi.Input<String> annotationId,

  /// The feedback that the customer has about the answer in `data`.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnswerFeedbackResponse
  >
  answerFeedback,

  /// Agent Assist Article Suggestion data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ArticleSuggestionDataResponse
  >
  articleSuggestion,

  /// Conversation summarization suggestion data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse
  >
  conversationSummarizationSuggestion,

  /// The time at which this annotation was created.
  required final pulumi.Input<String> createTime,

  /// Dialogflow interaction data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1DialogflowInteractionDataResponse
  >
  dialogflowInteraction,

  /// The boundary in the conversation where the annotation ends, inclusive.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse
  >
  endBoundary,

  /// Agent Assist FAQ answer data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1FaqAnswerDataResponse
  >
  faqAnswer,

  /// Agent Assist Smart Compose suggestion data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SmartComposeSuggestionDataResponse
  >
  smartComposeSuggestion,

  /// Agent Assist Smart Reply data.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SmartReplyDataResponse
  >
  smartReply,

  /// The boundary in the conversation where the annotation starts, inclusive.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse
  >
  startBoundary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationId': annotationId,
      'answerFeedback':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnswerFeedbackResponse,
            Map<String, dynamic>
          >(answerFeedback, (value) => value.toMap()),
      'articleSuggestion':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1ArticleSuggestionDataResponse,
            Map<String, dynamic>
          >(articleSuggestion, (value) => value.toMap()),
      'conversationSummarizationSuggestion':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse,
            Map<String, dynamic>
          >(conversationSummarizationSuggestion, (value) => value.toMap()),
      'createTime': createTime,
      'dialogflowInteraction':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1DialogflowInteractionDataResponse,
            Map<String, dynamic>
          >(dialogflowInteraction, (value) => value.toMap()),
      'endBoundary':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse,
            Map<String, dynamic>
          >(endBoundary, (value) => value.toMap()),
      'faqAnswer':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1FaqAnswerDataResponse,
            Map<String, dynamic>
          >(faqAnswer, (value) => value.toMap()),
      'smartComposeSuggestion':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SmartComposeSuggestionDataResponse,
            Map<String, dynamic>
          >(smartComposeSuggestion, (value) => value.toMap()),
      'smartReply':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SmartReplyDataResponse,
            Map<String, dynamic>
          >(smartReply, (value) => value.toMap()),
      'startBoundary':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse,
            Map<String, dynamic>
          >(startBoundary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationId: pulumi.decodeInput(
        map['annotationId'],
        pulumi.decodeString,
      ),
      answerFeedback: pulumi.decodeObjectInput(
        map['answerFeedback'],
        GoogleCloudContactcenterinsightsV1AnswerFeedbackResponse.fromMap,
      ),
      articleSuggestion: pulumi.decodeObjectInput(
        map['articleSuggestion'],
        GoogleCloudContactcenterinsightsV1ArticleSuggestionDataResponse.fromMap,
      ),
      conversationSummarizationSuggestion: pulumi.decodeObjectInput(
        map['conversationSummarizationSuggestion'],
        GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse
            .fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dialogflowInteraction: pulumi.decodeObjectInput(
        map['dialogflowInteraction'],
        GoogleCloudContactcenterinsightsV1DialogflowInteractionDataResponse
            .fromMap,
      ),
      endBoundary: pulumi.decodeObjectInput(
        map['endBoundary'],
        GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse.fromMap,
      ),
      faqAnswer: pulumi.decodeObjectInput(
        map['faqAnswer'],
        GoogleCloudContactcenterinsightsV1FaqAnswerDataResponse.fromMap,
      ),
      smartComposeSuggestion: pulumi.decodeObjectInput(
        map['smartComposeSuggestion'],
        GoogleCloudContactcenterinsightsV1SmartComposeSuggestionDataResponse
            .fromMap,
      ),
      smartReply: pulumi.decodeObjectInput(
        map['smartReply'],
        GoogleCloudContactcenterinsightsV1SmartReplyDataResponse.fromMap,
      ),
      startBoundary: pulumi.decodeObjectInput(
        map['startBoundary'],
        GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse.fromMap,
      ),
    );
  }
}
