// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata from Dialogflow relating to the current transcript segment.
class const GoogleCloudContactcenterinsightsV1ConversationTranscriptTranscriptSegmentDialogflowSegmentMetadataResponse({
  /// Whether the transcript segment was covered under the configured smart reply allowlist in Agent Assist.
  required final pulumi.Input<bool> smartReplyAllowlistCovered,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'smartReplyAllowlistCovered': smartReplyAllowlistCovered,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      smartReplyAllowlistCovered: pulumi.decodeInput(
        map['smartReplyAllowlistCovered'],
        pulumi.decodeBool,
      ),
    );
  }
}
