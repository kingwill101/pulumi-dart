// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_conversation_phone_number_response.dart';

/// Result data returned by getConversation.
class const GetConversationDialogflowV2beta1Result({
  /// The Conversation Profile to be used to configure this Conversation. This field cannot be updated. Format: `projects//locations//conversationProfiles/`.
  final String? conversationProfile,

  /// The stage of a conversation. It indicates whether the virtual agent or a human agent is handling the conversation. If the conversation is created with the conversation profile that has Dialogflow config set, defaults to ConversationStage.VIRTUAL_AGENT_STAGE; Otherwise, defaults to ConversationStage.HUMAN_ASSIST_STAGE. If the conversation is created with the conversation profile that has Dialogflow config set but explicitly sets conversation_stage to ConversationStage.HUMAN_ASSIST_STAGE, it skips ConversationStage.VIRTUAL_AGENT_STAGE stage and directly goes to ConversationStage.HUMAN_ASSIST_STAGE.
  final String? conversationStage,

  /// The time the conversation was finished.
  final String? endTime,

  /// The current state of the Conversation.
  final String? lifecycleState,

  /// The unique identifier of this conversation. Format: `projects//locations//conversations/`.
  final String? name,

  /// Required if the conversation is to be connected over telephony.
  final GoogleCloudDialogflowV2beta1ConversationPhoneNumberResponse?
  phoneNumber,

  /// The time the conversation was started.
  final String? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationProfile': ?conversationProfile,
      'conversationStage': ?conversationStage,
      'endTime': ?endTime,
      'lifecycleState': ?lifecycleState,
      'name': ?name,
      'phoneNumber': ?phoneNumber?.toMap(),
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationProfile: pulumi.decodeOptional(
        map['conversationProfile'],
        pulumi.decodeString,
      ),
      conversationStage: pulumi.decodeOptional(
        map['conversationStage'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeNullableObject(
        map['phoneNumber'],
        GoogleCloudDialogflowV2beta1ConversationPhoneNumberResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
    );
  }
}
