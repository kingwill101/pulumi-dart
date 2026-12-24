// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_reply_response.dart';
import 'google_cloud_discoveryengine_v1alpha_text_input_response.dart';

/// Defines a conversation message.
class const GoogleCloudDiscoveryengineV1alphaConversationMessageResponse({
  /// Message creation timestamp.
  required final pulumi.Input<String> createTime,

  /// Search reply.
  required final pulumi.Input<GoogleCloudDiscoveryengineV1alphaReplyResponse>
  reply,

  /// User text input.
  required final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaTextInputResponse
  >
  userInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'reply':
          pulumi.Input.mapInputValue<
            GoogleCloudDiscoveryengineV1alphaReplyResponse,
            Map<String, dynamic>
          >(reply, (value) => value.toMap()),
      'userInput':
          pulumi.Input.mapInputValue<
            GoogleCloudDiscoveryengineV1alphaTextInputResponse,
            Map<String, dynamic>
          >(userInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      reply: pulumi.decodeObjectInput(
        map['reply'],
        GoogleCloudDiscoveryengineV1alphaReplyResponse.fromMap,
      ),
      userInput: pulumi.decodeObjectInput(
        map['userInput'],
        GoogleCloudDiscoveryengineV1alphaTextInputResponse.fromMap,
      ),
    );
  }
}
