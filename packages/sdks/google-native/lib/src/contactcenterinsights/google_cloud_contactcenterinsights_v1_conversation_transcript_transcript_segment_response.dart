// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_conversation_participant_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_transcript_transcript_segment_dialogflow_segment_metadata_response.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_transcript_transcript_segment_word_info_response.dart';
import 'google_cloud_contactcenterinsights_v1_sentiment_data_response.dart';

/// A segment of a full transcript.
class const GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentResponse({
  /// For conversations derived from multi-channel audio, this is the channel number corresponding to the audio from that channel. For audioChannelCount = N, its output values can range from '1' to 'N'. A channel tag of 0 indicates that the audio is mono.
  required final pulumi.Input<int> channelTag,

  /// A confidence estimate between 0.0 and 1.0 of the fidelity of this segment. A default value of 0.0 indicates that the value is unset.
  required final pulumi.Input<double> confidence,

  /// CCAI metadata relating to the current transcript segment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentDialogflowSegmentMetadataResponse
  >
  dialogflowSegmentMetadata,

  /// The language code of this segment as a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag. Example: "en-US".
  required final pulumi.Input<String> languageCode,

  /// The time that the message occurred, if provided.
  required final pulumi.Input<String> messageTime,

  /// The participant of this segment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ConversationParticipantResponse
  >
  segmentParticipant,

  /// The sentiment for this transcript segment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SentimentDataResponse
  >
  sentiment,

  /// The text of this segment.
  required final pulumi.Input<String> text,

  /// A list of the word-specific information for each word in the segment.
  required final pulumi.Input<
    List<
      GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentWordInfoResponse
    >
  >
  words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTag': channelTag,
      'confidence': confidence,
      'dialogflowSegmentMetadata':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentDialogflowSegmentMetadataResponse,
            Map<String, dynamic>
          >(dialogflowSegmentMetadata, (value) => value.toMap()),
      'languageCode': languageCode,
      'messageTime': messageTime,
      'segmentParticipant':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1ConversationParticipantResponse,
            Map<String, dynamic>
          >(segmentParticipant, (value) => value.toMap()),
      'sentiment':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SentimentDataResponse,
            Map<String, dynamic>
          >(sentiment, (value) => value.toMap()),
      'text': text,
      'words':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentWordInfoResponse
            >,
            List<Map<String, dynamic>>
          >(
            words,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentWordInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTag: pulumi.decodeInput(map['channelTag'], pulumi.decodeInt),
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      dialogflowSegmentMetadata: pulumi.decodeObjectInput(
        map['dialogflowSegmentMetadata'],
        GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentDialogflowSegmentMetadataResponse
            .fromMap,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      messageTime: pulumi.decodeInput(map['messageTime'], pulumi.decodeString),
      segmentParticipant: pulumi.decodeObjectInput(
        map['segmentParticipant'],
        GoogleCloudContactcenterinsightsV1ConversationParticipantResponse
            .fromMap,
      ),
      sentiment: pulumi.decodeObjectInput(
        map['sentiment'],
        GoogleCloudContactcenterinsightsV1SentimentDataResponse.fromMap,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      words: pulumi.decodeInput(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentWordInfoResponse
              .fromMap,
        ),
      ),
    );
  }
}
