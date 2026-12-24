// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_reply.dart';
import 'google_cloud_discoveryengine_v1alpha_text_input.dart';

/// Defines a conversation message.
class const GoogleCloudDiscoveryengineV1alphaConversationMessage({
  /// Search reply.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaReply?>? reply,

  /// User text input.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaTextInput?>? userInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reply':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaReply,
            Map<String, dynamic>
          >(reply, (value) => value.toMap()),
      'userInput':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaTextInput,
            Map<String, dynamic>
          >(userInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reply: pulumi.decodeOptionalObjectInput(
        map['reply'],
        GoogleCloudDiscoveryengineV1alphaReply.fromMap,
      ),
      userInput: pulumi.decodeOptionalObjectInput(
        map['userInput'],
        GoogleCloudDiscoveryengineV1alphaTextInput.fromMap,
      ),
    );
  }
}
