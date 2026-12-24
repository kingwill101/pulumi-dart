// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_conversation_transcript_transcript_segment_response.dart';

/// A message representing the transcript of a conversation.
class const GoogleCloudContactcenterinsightsV1ConversationTranscriptResponse({
  /// A list of sequential transcript segments that comprise the conversation.
  required final pulumi.Input<
    List<
      GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentResponse
    >
  >
  transcriptSegments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transcriptSegments':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentResponse
            >,
            List<Map<String, dynamic>>
          >(
            transcriptSegments,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transcriptSegments: pulumi.decodeInput(
        map['transcriptSegments'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentResponse
              .fromMap,
        ),
      ),
    );
  }
}
