// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_analysis_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_call_metadata_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_data_source_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_summarization_suggestion_data_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_transcript_response.dart';
import 'google_cloud_contactcenterinsights_v1_runtime_annotation_response.dart';

/// Result data returned by getConversation.
class const GetConversationResult({
  /// An opaque, user-specified string representing the human agent who handled the conversation.
  final String? agentId,

  /// Call-specific metadata.
  final GoogleCloudContactcenterinsightsV1ConversationCallMetadataResponse?
  callMetadata,

  /// The time at which the conversation was created.
  final String? createTime,

  /// The source of the audio and transcription for the conversation.
  final GoogleCloudContactcenterinsightsV1ConversationDataSourceResponse?
  dataSource,

  /// All the matched Dialogflow intents in the call. The key corresponds to a Dialogflow intent, format: projects/{project}/agent/{agent}/intents/{intent}
  final Map<String, String>? dialogflowIntents,

  /// The duration of the conversation.
  final String? duration,

  /// The time at which this conversation should expire. After this time, the conversation data and any associated analyses will be deleted.
  final String? expireTime,

  /// A map for the user to specify any custom fields. A maximum of 20 labels per conversation is allowed, with a maximum of 256 characters per entry.
  final Map<String, String>? labels,

  /// A user-specified language code for the conversation.
  final String? languageCode,

  /// The conversation's latest analysis, if one exists.
  final GoogleCloudContactcenterinsightsV1AnalysisResponse? latestAnalysis,

  /// Latest summary of the conversation.
  final GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse?
  latestSummary,

  /// Immutable. The conversation medium, if unspecified will default to PHONE_CALL.
  final String? medium,

  /// Immutable. The resource name of the conversation. Format: projects/{project}/locations/{location}/conversations/{conversation}
  final String? name,

  /// Obfuscated user ID which the customer sent to us.
  final String? obfuscatedUserId,

  /// The annotations that were generated during the customer and agent interaction.
  final List<GoogleCloudContactcenterinsightsV1RuntimeAnnotationResponse>?
  runtimeAnnotations,

  /// The time at which the conversation started.
  final String? startTime,

  /// The conversation transcript.
  final GoogleCloudContactcenterinsightsV1ConversationTranscriptResponse?
  transcript,

  /// Input only. The TTL for this resource. If specified, then this TTL will be used to calculate the expire time.
  final String? ttl,

  /// The number of turns in the conversation.
  final int? turnCount,

  /// The most recent time at which the conversation was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'callMetadata': ?callMetadata?.toMap(),
      'createTime': ?createTime,
      'dataSource': ?dataSource?.toMap(),
      'dialogflowIntents': ?dialogflowIntents,
      'duration': ?duration,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'languageCode': ?languageCode,
      'latestAnalysis': ?latestAnalysis?.toMap(),
      'latestSummary': ?latestSummary?.toMap(),
      'medium': ?medium,
      'name': ?name,
      'obfuscatedUserId': ?obfuscatedUserId,
      'runtimeAnnotations': ?switch (runtimeAnnotations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudContactcenterinsightsV1RuntimeAnnotationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startTime': ?startTime,
      'transcript': ?transcript?.toMap(),
      'ttl': ?ttl,
      'turnCount': ?turnCount,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptional(map['agentId'], pulumi.decodeString),
      callMetadata: pulumi.decodeNullableObject(
        map['callMetadata'],
        GoogleCloudContactcenterinsightsV1ConversationCallMetadataResponse
            .fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSource: pulumi.decodeNullableObject(
        map['dataSource'],
        GoogleCloudContactcenterinsightsV1ConversationDataSourceResponse
            .fromMap,
      ),
      dialogflowIntents: pulumi.decodeOptional(
        map['dialogflowIntents'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      latestAnalysis: pulumi.decodeNullableObject(
        map['latestAnalysis'],
        GoogleCloudContactcenterinsightsV1AnalysisResponse.fromMap,
      ),
      latestSummary: pulumi.decodeNullableObject(
        map['latestSummary'],
        GoogleCloudContactcenterinsightsV1ConversationSummarizationSuggestionDataResponse
            .fromMap,
      ),
      medium: pulumi.decodeOptional(map['medium'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      obfuscatedUserId: pulumi.decodeOptional(
        map['obfuscatedUserId'],
        pulumi.decodeString,
      ),
      runtimeAnnotations: pulumi.decodeOptional(
        map['runtimeAnnotations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1RuntimeAnnotationResponse.fromMap,
        ),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      transcript: pulumi.decodeNullableObject(
        map['transcript'],
        GoogleCloudContactcenterinsightsV1ConversationTranscriptResponse
            .fromMap,
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      turnCount: pulumi.decodeOptional(map['turnCount'], pulumi.decodeInt),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
