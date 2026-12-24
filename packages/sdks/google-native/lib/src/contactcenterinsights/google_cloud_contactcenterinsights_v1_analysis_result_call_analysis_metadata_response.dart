// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_call_annotation_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_level_sentiment_response.dart';
import 'google_cloud_contactcenterinsights_v1_issue_model_result_response.dart';

/// Call-specific metadata created during analysis.
class const GoogleCloudContactcenterinsightsV1AnalysisResultCallAnalysisMetadataResponse({
  /// A list of call annotations that apply to this call.
  required final pulumi.Input<
    List<GoogleCloudContactcenterinsightsV1CallAnnotationResponse>
  >
  annotations,

  /// All the entities in the call.
  required final pulumi.Input<Map<String, String>> entities,

  /// All the matched intents in the call.
  required final pulumi.Input<Map<String, String>> intents,

  /// Overall conversation-level issue modeling result.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IssueModelResultResponse
  >
  issueModelResult,

  /// All the matched phrase matchers in the call.
  required final pulumi.Input<Map<String, String>> phraseMatchers,

  /// Overall conversation-level sentiment for each channel of the call.
  required final pulumi.Input<
    List<GoogleCloudContactcenterinsightsV1ConversationLevelSentimentResponse>
  >
  sentiments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContactcenterinsightsV1CallAnnotationResponse>,
            List<Map<String, dynamic>>
          >(
            annotations,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1CallAnnotationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entities': entities,
      'intents': intents,
      'issueModelResult':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1IssueModelResultResponse,
            Map<String, dynamic>
          >(issueModelResult, (value) => value.toMap()),
      'phraseMatchers': phraseMatchers,
      'sentiments':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudContactcenterinsightsV1ConversationLevelSentimentResponse
            >,
            List<Map<String, dynamic>>
          >(
            sentiments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1ConversationLevelSentimentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1CallAnnotationResponse.fromMap,
        ),
      ),
      entities: pulumi.decodeInput(
        map['entities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      intents: pulumi.decodeInput(
        map['intents'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      issueModelResult: pulumi.decodeObjectInput(
        map['issueModelResult'],
        GoogleCloudContactcenterinsightsV1IssueModelResultResponse.fromMap,
      ),
      phraseMatchers: pulumi.decodeInput(
        map['phraseMatchers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sentiments: pulumi.decodeInput(
        map['sentiments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1ConversationLevelSentimentResponse
              .fromMap,
        ),
      ),
    );
  }
}
