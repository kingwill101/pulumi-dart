// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_annotation_boundary_response.dart';
import 'google_cloud_contactcenterinsights_v1_entity_mention_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_intent_match_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_issue_match_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_phrase_match_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_sentiment_data_response.dart';

/// A piece of metadata that applies to a window of a call.
class const GoogleCloudContactcenterinsightsV1CallAnnotationResponse({
  /// The boundary in the conversation where the annotation ends, inclusive.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse
  >
  annotationEndBoundary,

  /// The boundary in the conversation where the annotation starts, inclusive.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse
  >
  annotationStartBoundary,

  /// The channel of the audio where the annotation occurs. For single-channel audio, this field is not populated.
  required final pulumi.Input<int> channelTag,

  /// Data specifying an entity mention.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1EntityMentionDataResponse
  >
  entityMentionData,

  /// Data specifying a hold.
  required final pulumi.Input<Map<String, dynamic>> holdData,

  /// Data specifying an intent match.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IntentMatchDataResponse
  >
  intentMatchData,

  /// Data specifying an interruption.
  required final pulumi.Input<Map<String, dynamic>> interruptionData,

  /// Data specifying an issue match.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IssueMatchDataResponse
  >
  issueMatchData,

  /// Data specifying a phrase match.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1PhraseMatchDataResponse
  >
  phraseMatchData,

  /// Data specifying sentiment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SentimentDataResponse
  >
  sentimentData,

  /// Data specifying silence.
  required final pulumi.Input<Map<String, dynamic>> silenceData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationEndBoundary':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse,
            Map<String, dynamic>
          >(annotationEndBoundary, (value) => value.toMap()),
      'annotationStartBoundary':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse,
            Map<String, dynamic>
          >(annotationStartBoundary, (value) => value.toMap()),
      'channelTag': channelTag,
      'entityMentionData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1EntityMentionDataResponse,
            Map<String, dynamic>
          >(entityMentionData, (value) => value.toMap()),
      'holdData': holdData,
      'intentMatchData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1IntentMatchDataResponse,
            Map<String, dynamic>
          >(intentMatchData, (value) => value.toMap()),
      'interruptionData': interruptionData,
      'issueMatchData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1IssueMatchDataResponse,
            Map<String, dynamic>
          >(issueMatchData, (value) => value.toMap()),
      'phraseMatchData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1PhraseMatchDataResponse,
            Map<String, dynamic>
          >(phraseMatchData, (value) => value.toMap()),
      'sentimentData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SentimentDataResponse,
            Map<String, dynamic>
          >(sentimentData, (value) => value.toMap()),
      'silenceData': silenceData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationEndBoundary: pulumi.decodeObjectInput(
        map['annotationEndBoundary'],
        GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse.fromMap,
      ),
      annotationStartBoundary: pulumi.decodeObjectInput(
        map['annotationStartBoundary'],
        GoogleCloudContactcenterinsightsV1AnnotationBoundaryResponse.fromMap,
      ),
      channelTag: pulumi.decodeInput(map['channelTag'], pulumi.decodeInt),
      entityMentionData: pulumi.decodeObjectInput(
        map['entityMentionData'],
        GoogleCloudContactcenterinsightsV1EntityMentionDataResponse.fromMap,
      ),
      holdData: pulumi.decodeInput(
        map['holdData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      intentMatchData: pulumi.decodeObjectInput(
        map['intentMatchData'],
        GoogleCloudContactcenterinsightsV1IntentMatchDataResponse.fromMap,
      ),
      interruptionData: pulumi.decodeInput(
        map['interruptionData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      issueMatchData: pulumi.decodeObjectInput(
        map['issueMatchData'],
        GoogleCloudContactcenterinsightsV1IssueMatchDataResponse.fromMap,
      ),
      phraseMatchData: pulumi.decodeObjectInput(
        map['phraseMatchData'],
        GoogleCloudContactcenterinsightsV1PhraseMatchDataResponse.fromMap,
      ),
      sentimentData: pulumi.decodeObjectInput(
        map['sentimentData'],
        GoogleCloudContactcenterinsightsV1SentimentDataResponse.fromMap,
      ),
      silenceData: pulumi.decodeInput(
        map['silenceData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
