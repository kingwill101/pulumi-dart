// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_flow_transition_route_trigger_fulfillment_message_conversation_success.dart';
import 'cx_flow_transition_route_trigger_fulfillment_message_live_agent_handoff.dart';
import 'cx_flow_transition_route_trigger_fulfillment_message_output_audio_text.dart';
import 'cx_flow_transition_route_trigger_fulfillment_message_play_audio.dart';
import 'cx_flow_transition_route_trigger_fulfillment_message_telephony_transfer_call.dart';
import 'cx_flow_transition_route_trigger_fulfillment_message_text.dart';

class const CxFlowTransitionRouteTriggerFulfillmentMessage({
  /// The channel which the response is associated with. Clients can specify the channel via QueryParameters.channel, and only associated channel response will be returned.
  final pulumi.Input<String?>? channel,

  /// Indicates that the conversation succeeded, i.e., the bot handled the issue that the customer talked to it about.
  /// Dialogflow only uses this to determine which conversations should be counted as successful and doesn't process the metadata in this message in any way. Note that Dialogflow also considers conversations that get to the conversation end page as successful even if they don't return ConversationSuccess.
  /// You may set this, for example:
  /// * In the entryFulfillment of a Page if entering the page indicates that the conversation succeeded.
  /// * In a webhook response when you determine that you handled the customer issue.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<
    CxFlowTransitionRouteTriggerFulfillmentMessageConversationSuccess?
  >?
  conversationSuccess,

  /// Indicates that the conversation should be handed off to a live agent.
  /// Dialogflow only uses this to determine which conversations were handed off to a human agent for measurement purposes. What else to do with this signal is up to you and your handoff procedures.
  /// You may set this, for example:
  /// * In the entryFulfillment of a Page if entering the page indicates something went extremely wrong in the conversation.
  /// * In a webhook response when you determine that the customer issue can only be handled by a human.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<
    CxFlowTransitionRouteTriggerFulfillmentMessageLiveAgentHandoff?
  >?
  liveAgentHandoff,

  /// A text or ssml response that is preferentially used for TTS output audio synthesis, as described in the comment on the ResponseMessage message.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<
    CxFlowTransitionRouteTriggerFulfillmentMessageOutputAudioText?
  >?
  outputAudioText,

  /// Returns a response containing a custom, platform-specific payload.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  final pulumi.Input<String?>? payload,

  /// Specifies an audio clip to be played by the client as part of the response.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxFlowTransitionRouteTriggerFulfillmentMessagePlayAudio?>?
  playAudio,

  /// Represents the signal that telles the client to transfer the phone call connected to the agent to a third-party endpoint.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<
    CxFlowTransitionRouteTriggerFulfillmentMessageTelephonyTransferCall?
  >?
  telephonyTransferCall,

  /// The text response message.
  /// This field is part of a union field `message`: Only one of `text`, `payload`, `conversationSuccess`, `outputAudioText`, `liveAgentHandoff`, `endInteraction`, `playAudio`, `mixedAudio`, `telephonyTransferCall`, or `knowledgeInfoCard` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxFlowTransitionRouteTriggerFulfillmentMessageText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': ?channel,
      'conversationSuccess':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessageConversationSuccess,
            Map<String, dynamic>
          >(conversationSuccess, (value) => value.toMap()),
      'liveAgentHandoff':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessageLiveAgentHandoff,
            Map<String, dynamic>
          >(liveAgentHandoff, (value) => value.toMap()),
      'outputAudioText':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessageOutputAudioText,
            Map<String, dynamic>
          >(outputAudioText, (value) => value.toMap()),
      'payload': ?payload,
      'playAudio':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessagePlayAudio,
            Map<String, dynamic>
          >(playAudio, (value) => value.toMap()),
      'telephonyTransferCall':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessageTelephonyTransferCall,
            Map<String, dynamic>
          >(telephonyTransferCall, (value) => value.toMap()),
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillmentMessageText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
      conversationSuccess: pulumi.decodeOptionalObjectInput(
        map['conversationSuccess'],
        CxFlowTransitionRouteTriggerFulfillmentMessageConversationSuccess
            .fromMap,
      ),
      liveAgentHandoff: pulumi.decodeOptionalObjectInput(
        map['liveAgentHandoff'],
        CxFlowTransitionRouteTriggerFulfillmentMessageLiveAgentHandoff.fromMap,
      ),
      outputAudioText: pulumi.decodeOptionalObjectInput(
        map['outputAudioText'],
        CxFlowTransitionRouteTriggerFulfillmentMessageOutputAudioText.fromMap,
      ),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      playAudio: pulumi.decodeOptionalObjectInput(
        map['playAudio'],
        CxFlowTransitionRouteTriggerFulfillmentMessagePlayAudio.fromMap,
      ),
      telephonyTransferCall: pulumi.decodeOptionalObjectInput(
        map['telephonyTransferCall'],
        CxFlowTransitionRouteTriggerFulfillmentMessageTelephonyTransferCall
            .fromMap,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        CxFlowTransitionRouteTriggerFulfillmentMessageText.fromMap,
      ),
    );
  }
}
