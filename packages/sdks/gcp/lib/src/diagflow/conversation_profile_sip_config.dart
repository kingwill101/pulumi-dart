// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileSipConfig({
  /// Allows interactions with a Dialogflow virtual agent even if the call is connected for SIPREC purposes.
  final pulumi.Input<bool?>? allowVirtualAgentInteraction,

  /// List of inbound call leg headers to be copied to outbound call legs created later.
  final pulumi.Input<List<String>?>? copyInboundCallLegHeaders,

  /// Asks Dialogflow Telephony to create the conversation provided in the SIP header on the fly when the call comes in.
  final pulumi.Input<bool?>? createConversationOnTheFly,

  /// Ignores any media direction in the reINVITE SDP offer. Reuse the previous media direction.
  final pulumi.Input<bool?>? ignoreReinviteMediaDirection,

  /// Starts the conversation with inactive SDP directives
  final pulumi.Input<bool?>? inactiveStart,

  /// Keeps the conversation running even if the call is disconnected.
  final pulumi.Input<bool?>? keepConversationRunning,

  /// Max duration for audio recording. Overrides the default value of 15 min. Max value is 8 hours.
  final pulumi.Input<String?>? maxAudioRecordingDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVirtualAgentInteraction': ?allowVirtualAgentInteraction,
      'copyInboundCallLegHeaders': ?copyInboundCallLegHeaders,
      'createConversationOnTheFly': ?createConversationOnTheFly,
      'ignoreReinviteMediaDirection': ?ignoreReinviteMediaDirection,
      'inactiveStart': ?inactiveStart,
      'keepConversationRunning': ?keepConversationRunning,
      'maxAudioRecordingDuration': ?maxAudioRecordingDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVirtualAgentInteraction: pulumi.decodeOptionalInput(
        map['allowVirtualAgentInteraction'],
        pulumi.decodeBool,
      ),
      copyInboundCallLegHeaders: pulumi.decodeOptionalInput(
        map['copyInboundCallLegHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createConversationOnTheFly: pulumi.decodeOptionalInput(
        map['createConversationOnTheFly'],
        pulumi.decodeBool,
      ),
      ignoreReinviteMediaDirection: pulumi.decodeOptionalInput(
        map['ignoreReinviteMediaDirection'],
        pulumi.decodeBool,
      ),
      inactiveStart: pulumi.decodeOptionalInput(
        map['inactiveStart'],
        pulumi.decodeBool,
      ),
      keepConversationRunning: pulumi.decodeOptionalInput(
        map['keepConversationRunning'],
        pulumi.decodeBool,
      ),
      maxAudioRecordingDuration: pulumi.decodeOptionalInput(
        map['maxAudioRecordingDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
