// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_reply.dart';
import 'google_cloud_discoveryengine_v1beta_text_input.dart';

/// Defines a conversation message.
class const GoogleCloudDiscoveryengineV1betaConversationMessage({
  /// Search reply.
  final pulumi.Input<GoogleCloudDiscoveryengineV1betaReply?>? reply,

  /// User text input.
  final pulumi.Input<GoogleCloudDiscoveryengineV1betaTextInput?>? userInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reply':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1betaReply,
            Map<String, dynamic>
          >(reply, (value) => value.toMap()),
      'userInput':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1betaTextInput,
            Map<String, dynamic>
          >(userInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reply: pulumi.decodeOptionalObjectInput(
        map['reply'],
        GoogleCloudDiscoveryengineV1betaReply.fromMap,
      ),
      userInput: pulumi.decodeOptionalObjectInput(
        map['userInput'],
        GoogleCloudDiscoveryengineV1betaTextInput.fromMap,
      ),
    );
  }
}
